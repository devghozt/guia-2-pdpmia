from pathlib import Path
import re
import zipfile
import xml.etree.ElementTree as ET


ARTICLE_DIR = Path(__file__).resolve().parent
SOURCE = ARTICLE_DIR.parent / "docs" / "Consultas_SQL_ClassicModels_APA.docx"
OUTPUT = ARTICLE_DIR / "consultas_sql.tex"
IMAGE_DIR = ARTICLE_DIR / "images" / "sql"
AIRQUALITY_IMAGE_DIR = (
    ARTICLE_DIR / "images" / "knowledge_transfer_activities" / "activity_1"
)
AIRQUALITY_OUTPUT = ARTICLE_DIR / "airquality_figures.tex"

NS = {
    "a": "http://schemas.openxmlformats.org/drawingml/2006/main",
    "r": "http://schemas.openxmlformats.org/officeDocument/2006/relationships",
    "w": "http://schemas.openxmlformats.org/wordprocessingml/2006/main",
}


def escape_tex(text):
    replacements = {
        "\\": r"\textbackslash{}",
        "&": r"\&",
        "%": r"\%",
        "$": r"\$",
        "#": r"\#",
        "_": r"\_",
        "{": r"\{",
        "}": r"\}",
        "~": r"\textasciitilde{}",
        "^": r"\textasciicircum{}",
    }
    return "".join(replacements.get(char, char) for char in text)


if not SOURCE.is_file():
    raise FileNotFoundError(f"No se encontró el documento fuente: {SOURCE}")

IMAGE_DIR.mkdir(parents=True, exist_ok=True)

with zipfile.ZipFile(SOURCE) as docx:
    document = ET.fromstring(docx.read("word/document.xml"))
    relationships = ET.fromstring(docx.read("word/_rels/document.xml.rels"))
    targets = {item.attrib["Id"]: item.attrib["Target"] for item in relationships}
    body = document.find("w:body", NS)
    if body is None:
        raise ValueError("El DOCX no contiene el cuerpo del documento.")

    nodes = list(body)
    start_index = next(
        (
            index
            for index, node in enumerate(nodes)
            if "Este documento reúne" in "".join(
                item.text or "" for item in node.findall(".//w:t", NS)
            )
        ),
        None,
    )
    if start_index is None:
        raise ValueError("No se encontró la introducción del informe SQL.")

    output = [
        r"\noindent Este documento reúne las consultas SQL elaboradas sobre la "
        r"base de datos ClassicModels para responder quince requerimientos. "
        r"Para cada uno se presenta el enunciado, la consulta y la captura "
        r"del resultado.",
        "",
    ]
    image_number = 0
    pending_figure = None

    for node in nodes[start_index + 1 :]:
        if node.tag.endswith("}p"):
            text = "".join(item.text or "" for item in node.findall(".//w:t", NS)).strip()
            image_ids = [
                item.attrib.get(f"{{{NS['r']}}}embed")
                for item in node.findall(".//a:blip", NS)
            ]

            if text.startswith("Requerimiento "):
                output.extend(
                    [
                        r"\clearpage",
                        r"\subsubsection*{" + escape_tex(text) + "}",
                        r"\addcontentsline{toc}{subsubsection}{"
                        + escape_tex(text)
                        + "}",
                        "",
                    ]
                )
                pending_figure = None
                continue

            if re.fullmatch(r"Figura\s+\d+", text):
                pending_figure = text
                continue

            if pending_figure and text and not image_ids:
                pending_figure += ". " + text
                continue

            if image_ids:
                for image_id in image_ids:
                    target = targets.get(image_id)
                    if not target:
                        raise ValueError(
                            f"No se encontró la imagen asociada a {image_id}."
                        )
                    source_image = "word/" + target.replace("\\", "/")
                    image_suffix = Path(target).suffix or ".png"
                    image_number += 1
                    image_name = f"sql-figure-{image_number:02d}{image_suffix}"
                    image_path = IMAGE_DIR / image_name
                    image_path.write_bytes(docx.read(source_image))
                    caption = pending_figure or f"Figura {image_number}"
                    output.extend(
                        [
                            r"\begin{center}",
                            r"\includegraphics[width=\linewidth,"
                            r"height=0.38\textheight,keepaspectratio]{"
                            + "images/sql/"
                            + image_name
                            + "}",
                            r"\par\small " + escape_tex(caption),
                            r"\end{center}",
                            "",
                        ]
                    )
                    pending_figure = None
                continue

            if text:
                if text.startswith("¿"):
                    output.append(r"\textit{" + escape_tex(text) + r"}\par")
                else:
                    output.append(escape_tex(text) + r"\par")
                output.append("")

if image_number == 0:
    raise ValueError("No se encontraron capturas de pantalla en el documento SQL.")

OUTPUT.write_text("\n".join(output) + "\n", encoding="utf-8")
print(f"Se prepararon {image_number} capturas SQL en {IMAGE_DIR}.")

airquality_images = sorted(
    AIRQUALITY_IMAGE_DIR.rglob("*.png"),
    key=lambda path: [
        int(part) if part.isdigit() else part.lower()
        for part in re.split(r"(\d+)", path.relative_to(AIRQUALITY_IMAGE_DIR).as_posix())
    ],
) if AIRQUALITY_IMAGE_DIR.exists() else []

airquality_titles = {
    "ozone_boxplot_global": "Diagrama de caja global de ozono",
    "ozone_boxplot_monthly": "Diagramas de caja de ozono por mes",
    "ozone_distribution": "Distribución de ozono",
    "ozone_distribution_aug": "Distribución de ozono en agosto",
    "ozone_distribution_jul": "Distribución de ozono en julio",
    "ozone_distribution_jun": "Distribución de ozono en junio",
    "ozone_distribution_may": "Distribución de ozono en mayo",
    "ozone_distribution_sep": "Distribución de ozono en septiembre",
    "ozone_na_by_month": "Valores faltantes de ozono por mes",
    "ozone_valid_by_month": "Observaciones válidas de ozono por mes",
    "variables_boxplot_standardized": "Variables estandarizadas",
    "ozone_outliers_monthly": "Valores atípicos de ozono por mes",
    "correlation_heatmap": "Mapa de calor de correlaciones",
    "scatter_matrix": "Matriz de dispersión",
    "temperature_ozone_scatter": "Dispersión de temperatura y ozono",
    "pca_pc1_pc2_by_month": "Componentes principales PC1 y PC2 por mes",
    "temperature_ozone_wind_by_month": "Temperatura, ozono y viento por mes",
    "temperature_ozone_sensitivity": "Sensibilidad de la correlación temperatura-ozono",
}

airquality_output = []
for image_path in airquality_images:
    phase_number = image_path.parent.name.replace("phase_", "", 1)
    phase = f"Fase {phase_number}"
    title = airquality_titles.get(
        image_path.stem,
        image_path.stem.replace("_", " "),
    )
    relative_path = image_path.relative_to(ARTICLE_DIR).as_posix()
    airquality_output.extend(
        [
            r"\begin{figure}[H]",
            r"\centering",
            r"\includegraphics[width=\textwidth,height=0.72\textheight,"
            r"keepaspectratio]{"
            + relative_path
            + "}",
            r"\caption{Análisis de airquality — "
            + escape_tex(phase + ": " + title)
            + "}",
            r"\end{figure}",
            "",
        ]
    )

AIRQUALITY_OUTPUT.write_text(
    "\n".join(airquality_output) + "\n",
    encoding="utf-8",
)
print(f"Se integrarán {len(airquality_images)} gráficos de airquality disponibles.")
