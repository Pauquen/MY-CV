/*
  Plantilla CV (ATS-friendly, una columna) — Paulo Quenta (versión con foto)
  Compilar: typst compile --ignore-system-fonts <archivo>.typ <salida>.pdf
  Fuente de verdad. Mantén contenido fiel (no inventar métricas).
  Foto: usa ../images/foto-perfil2-480.webp (o foto-perfil2-900.webp) según preferencia.
*/

#set page(paper: "a4", margin: (x: 1.8cm, y: 1.7cm))
#set text(size: 10.4pt, lang: "es")
#set par(justify: false, leading: 0.78em)
#set list(indent: 0.9em, body-indent: 0.55em, spacing: 0.7em)

#show heading.where(level: 1): it => {
  set text(size: 21pt, weight: "bold")
  set align(center)
  block(below: 0.25em, it.body)
}
#show heading.where(level: 2): it => {
  set text(size: 10.3pt, weight: "bold")
  block(above: 1.1em, below: 0.45em)[
    #upper(it.body)
    #v(-0.5em)
    #line(length: 100%, stroke: 0.6pt)
  ]
}

#let entry(left, right-side, detail: none) = {
  block(above: 0.45em, below: 0.45em)[
    #grid(columns: (1fr, auto), gutter: 0.8em, left, align(right)[#right-side])
    #if detail != none { block(above: 0.22em, below: 0.1em, inset: (right: 0.2em), detail) }
  ]
}

#let header(role, photo: "../images/foto-perfil2-480.webp") = [
  #block(below: 0.5em)[
    #grid(
      columns: (2.35cm, 1fr),
      gutter: 1em,
      align: (left + horizon, left + horizon),
      block(
        width: 2.35cm,
        height: 2.9cm,
        clip: true,
        radius: 6pt,
        stroke: 0.6pt + luma(180),
      )[
        #image(photo, width: 100%, height: 100%, fit: "cover")
      ],
      [
        #block(below: 0.35em)[
          #text(size: 22pt, weight: "bold", tracking: 0.02em)[Paulo Estefano Quenta Ahumada]
        ]
        #block(below: 0.45em)[
          #text(size: 10.2pt, weight: "medium", fill: luma(35), tracking: 0.01em)[#role]
        ]
        #block(below: 0.1em)[
          #set text(size: 9.2pt, fill: luma(40))
          Arequipa, Perú · #link("mailto:estequentaa@gmail.com")[estequentaa\@gmail.com] · #link("https://github.com/Pauquen")[github.com/Pauquen] · #link("https://www.linkedin.com/in/paulo-quenta-ahumada-b79324307/")[LinkedIn] · #link("https://pauquen.github.io/MY-CV/")[Portafolio]
        ]
      ],
    )
    #v(0.25em)
    #line(length: 100%, stroke: 0.5pt + luma(180))
  ]
]

#let educacion = [
  == Educación
  #entry([*Universidad Nacional de San Agustín de Arequipa (UNSA)* — Ingeniería de Sistemas], [2024 – 2028 (en curso)], detail: [6.º ciclo. Cursos relevantes: programación, estructuras de datos, bases de datos y desarrollo de software.])
  #entry([*Universidad Nacional de San Agustín de Arequipa (UNSA)* — Ingeniería Industrial], [2026 – (en curso)], detail: [Formación complementaria en procesos y mejora continua.])
]

#let proyectos_web = [
  == Proyectos
  #entry([*Grob-Post* — Plataforma web full-stack para organización de estudio], [Angular, Django, PostgreSQL], detail: [Desarrollé una plataforma web para organizar horarios de estudio y compartir publicaciones en grupo, implementando la interfaz en Angular e integrando backend y base de datos con Django/PostgreSQL. #link("https://grob-post.netlify.app/")[Demo].])
  #entry([*Rumbo* — App web de orientación vocacional], [React, TypeScript, Node.js, Vite], detail: [Desarrollé una app web de orientación vocacional con dinámica de cartas y tres rondas (vocación, viabilidad y contexto), con cliente React + Vite y API Node.js; incluye una "Carta IA" opcional integrada con Google ADK. #link("https://github.com/Pauquen/rumbo")[Repositorio].])
]

#let proyectos_datos = [
  == Proyectos
  #entry([*Rumbo* — App web de orientación vocacional], [React, TypeScript, Node.js, Vite], detail: [Desarrollé una app web de orientación vocacional con dinámica de cartas y tres rondas (vocación, viabilidad y contexto), con cliente React + Vite y API Node.js; incluye una "Carta IA" opcional integrada con Google ADK. #link("https://github.com/Pauquen/rumbo")[Repositorio].])
  #entry([*Grob-Post* — Plataforma web full-stack para organización de estudio], [Angular, Django, PostgreSQL], detail: [Desarrollé una plataforma web para organizar horarios de estudio y compartir publicaciones en grupo (Angular + Django + PostgreSQL). #link("https://grob-post.netlify.app/")[Demo].])
]

#let proyectos_todos = [
  == Proyectos
  #entry([*Grob-Post* — Plataforma web full-stack para organización de estudio], [Angular, Django, PostgreSQL], detail: [Desarrollé una plataforma web para organizar horarios de estudio y compartir publicaciones en grupo, implementando la interfaz en Angular e integrando backend y base de datos con Django/PostgreSQL. #link("https://grob-post.netlify.app/")[Demo].])
  #entry([*Rumbo* — App web de orientación vocacional], [React, TypeScript, Node.js, Vite], detail: [Desarrollé una app web de orientación vocacional con dinámica de cartas y tres rondas (vocación, viabilidad y contexto), con cliente React + Vite y API Node.js; incluye una "Carta IA" opcional integrada con Google ADK. #link("https://github.com/Pauquen/rumbo")[Repositorio].])
]

#let hackathones = [
  == Experiencia y hackathones
  #entry([*HACK\[CIS\] UNI 2026* — Participante, desarrollo de prototipo], [5 dic 2026], detail: [Desarrollé un prototipo funcional en equipo durante 100 horas en HACK\[CIS\] UNI 2026, colaborando en el diseño e implementación de la solución.])
  #entry([*HACK4EDU 2025* — Equipo multidisciplinario (ProFuturo / UPSA)], [27–31 oct 2025], detail: [Construí en equipo multidisciplinario una aplicación web para evaluar educación y bienestar psicológico estudiantil (24 h), durante HACK4EDU 2025.])
  #entry([*NASA Space Apps Challenge 2025* — Equipo de desarrollo], [4–5 oct 2025], detail: [Desarrollé con mi equipo un prototipo web demostrativo para una simulación educativa básica en el NASA Space Apps Challenge 2025.])
]

#let certs_datos = [
  == Certificaciones
  - *Desarrollo con IA* — BIG School × MoureDev (6 h, 10 nov 2025). Certificado de asistencia.
  - *Claude Code in Action (Claude Code 101)* — Anthropic Education (23 abr 2026). Certificado de finalización.
  - *AWS Academy Graduate – Cloud Foundations* — AWS Academy (20 h, 11 ene 2026). #link("https://www.credly.com/go/EmMQHhsI")[Credly].
  - *Code in Place 2026 (CS106A, Python)* — Stanford University (abr–may 2026). #link("https://codeinplace.stanford.edu/cip6/certificate/h8jkwo")[Verificación].
  - *Linux Unhatched* — Cisco Networking Academy (23 abr 2026).
  - *V CILEA 2026* — Participante, CILEA (32 h académicas, 17–19 nov 2026, Arequipa).
]

#let certs_web = [
  == Certificaciones
  - *Code in Place 2026 (CS106A, Python)* — Stanford University (abr–may 2026). #link("https://codeinplace.stanford.edu/cip6/certificate/h8jkwo")[Verificación].
  - *Claude Code in Action (Claude Code 101)* — Anthropic Education (23 abr 2026).
  - *AWS Academy Graduate – Cloud Foundations* — AWS Academy (20 h, 11 ene 2026). #link("https://www.credly.com/go/EmMQHhsI")[Credly].
  - *Linux Unhatched* — Cisco Networking Academy (23 abr 2026).
  - *Desarrollo con IA* — BIG School × MoureDev (6 h, 10 nov 2025).
  - *V CILEA 2026* — Participante, CILEA (32 h académicas, 17–19 nov 2026, Arequipa).
]

#let certs_todos = [
  == Certificaciones (resumen)
  - *Claude Code in Action (Claude Code 101)* — Anthropic Education (23 abr 2026).
  - *AWS Academy Graduate – Cloud Foundations* — AWS Academy (20 h, 11 ene 2026). #link("https://www.credly.com/go/EmMQHhsI")[Credly].
  - *Code in Place 2026 (CS106A, Python)* — Stanford University (abr–may 2026). #link("https://codeinplace.stanford.edu/cip6/certificate/h8jkwo")[Verificación].
  - *Linux Unhatched* — Cisco Networking Academy (23 abr 2026).
  - *Desarrollo con IA* — BIG School × MoureDev (6 h, 10 nov 2025).
  - *V CILEA 2026* — Participante, CILEA (32 h académicas, 17–19 nov 2026, Arequipa).
  - *HACK\[CIS\] UNI 2026* — Participación / prototipo (100 h, 5 dic 2026).
  - *HACK4EDU 2025* — Participación (27–31 oct 2025, 24 h).
  - *NASA Space Apps Challenge 2025* — Participación (4–5 oct 2025).
]

#let skills_datos = [
  == Habilidades
  - *Datos/IA:* Python, NumPy (en aprendizaje), PySpark (en aprendizaje), fundamentos de análisis de datos.
  - *Desarrollo:* SQL, PostgreSQL, Git/GitHub, Java, Django, Angular (básico), HTML, CSS.
  - *Blandas:* trabajo en equipo, iniciativa, organización, adaptabilidad.
  - *Idiomas:* Español (nativo).
]

#let skills_web = [
  == Habilidades
  - *Desarrollo web:* Angular, HTML, CSS, TypeScript/JavaScript, Django, Node.js (básico).
  - *Lenguajes y datos:* Python, Java, SQL, PostgreSQL, Git/GitHub.
  - *En aprendizaje:* NumPy, PySpark, IA aplicada.
  - *Blandas:* trabajo en equipo, iniciativa, organización, adaptabilidad.
  - *Idiomas:* Español (nativo).
]

#let skills_todo = [
  == Habilidades
  - *Datos/IA:* Python, NumPy (en aprendizaje), PySpark (en aprendizaje), análisis de datos, fundamentos de IA.
  - *Desarrollo web:* Angular, HTML, CSS, TypeScript/JavaScript, Django, Node.js (básico).
  - *Base técnica:* Java, SQL, PostgreSQL, Git/GitHub.
  - *Blandas:* trabajo en equipo, iniciativa, organización, adaptabilidad.
  - *Idiomas:* Español (nativo).
]

#let cert-img(path, caption) = {
  block(above: 0.4em, below: 0.8em)[
    #image(path, width: 100%)
    #align(center)[#set text(size: 8.4pt, fill: luma(70)); #caption]
  ]
}

#let certificados_paginas() = [
  #pagebreak()
  = Certificados
  #align(center)[#set text(size: 9.5pt, fill: luma(70)); Evidencia de certificaciones y participaciones (más relevantes primero).]
  #v(0.6em)

  == Certificaciones técnicas
  #grid(columns: (1fr, 1fr), gutter: 1em,
    cert-img("../images/certs/cv/claude-code-101.jpg", [Claude Code in Action — Anthropic Education (2026)]),
    cert-img("../images/certs/cv/aws-cloud-foundations.jpg", [AWS Academy Cloud Foundations (2026)]),
    cert-img("../images/certs/cv/code-in-place-2026.jpg", [Code in Place 2026 — Stanford (2026)]),
    cert-img("../images/certs/cv/linux-unhatched.jpg", [Linux Unhatched — Cisco (2026)]),
    cert-img("../images/certs/cv/desarrollo-ia-bigschool.jpg", [Desarrollo con IA — BIG School (2025)]),
    cert-img("../images/certs/cv/cilea-2026.jpg", [V CILEA 2026 — Participación (2026)]),
  )

  == Hackathones y participación
  #grid(columns: (1fr, 1fr), gutter: 1em,
    cert-img("../images/certs/cv/hackcis-participacion.jpg", [HACK\[CIS\] UNI 2026 — Participación (2026)]),
    cert-img("../images/certs/cv/hack4edu-2025-cert.jpg", [HACK4EDU 2025 — Participación (2025)]),
    cert-img("../images/certs/cv/nasa-space-apps-2025-cert.jpg", [NASA Space Apps Challenge 2025 (2025)]),
  )
]

#let footer = []

#header[Estudiante de Ingeniería de Sistemas e Ingeniería Industrial | Datos & IA | Desarrollo Web]

== Resumen
Estudiante de Ingeniería de Sistemas e Ingeniería Industrial (UNSA, 6.º ciclo), con interés en análisis de datos/IA y desarrollo web. He construido prototipos y aplicaciones en hackathones y proyectos académicos (Angular, Django, PostgreSQL, Python), con enfoque en soluciones útiles y trabajo colaborativo.

#educacion
#proyectos_todos
#hackathones
#certs_todos
#skills_todo
#footer
#certificados_paginas()
