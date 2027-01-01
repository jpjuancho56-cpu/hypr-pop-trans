# :::writing{variant="document" id="43182"}

# 001 — Product Vision

**Language Learning Platform**

**Version:** 0.1 (Draft)

**Status:** Draft

**Last Updated:** July 2026

---

# 1. Purpose

Este documento define la visión, misión y principios fundamentales del producto.

Su propósito es establecer una dirección compartida para todas las decisiones relacionadas con el diseño pedagógico, la arquitectura del sistema, el desarrollo de software y la creación de contenido.

Este documento es **normativo**. Todas las especificaciones posteriores (Learning Methodology, Domain Model, Runtime Specification, RFCs y ADRs) deberán ser consistentes con los principios definidos aquí.

---

# 2. Vision

Nuestra visión es construir la plataforma más efectiva para adquirir idiomas mediante una experiencia de aprendizaje basada en evidencia científica, principios de lingüística aplicada y un diseño centrado en el funcionamiento del cerebro humano.

Aunque la primera versión del producto estará enfocada exclusivamente en **inglés para hispanohablantes**, la arquitectura pedagógica y tecnológica deberá permitir evolucionar hacia una plataforma capaz de enseñar cualquier idioma sin modificar sus principios fundamentales.

El objetivo no es únicamente enseñar inglés.

El objetivo es construir una plataforma que enseñe a las personas **cómo adquirir un idioma de forma eficiente y sostenible**.

---

# 3. Mission

Ayudar a los estudiantes hispanohablantes a desarrollar una competencia comunicativa real en inglés mediante experiencias de aprendizaje progresivas, contextualizadas y altamente reutilizables.

La plataforma debe reducir la distancia entre "estudiar inglés" y "usar inglés".

Cada lección deberá acercar al estudiante a una situación de comunicación auténtica.

---

# 4. Product Scope

## MVP

El alcance inicial del producto será:

- Inglés para hispanohablantes.
- Niveles CEFR A1 y A2.
- Aprendizaje autodirigido.
- Enfoque prioritario en comprensión, pronunciación y producción.
- Plataforma centrada en sesiones cortas de aprendizaje (microlearning).

El MVP no pretende cubrir todas las áreas del idioma.

Su objetivo es validar una metodología de adquisición del lenguaje.

---

## Long-Term Vision

En el largo plazo la plataforma podrá incorporar:

- Nuevos niveles (B1–C2).
- Nuevos idiomas.
- Aprendizaje adaptativo.
- Tutor inteligente basado en IA.
- Comunidad de aprendizaje.
- Contenido generado asistido por IA.
- Herramientas para docentes y creadores de contenido.

La expansión del producto nunca deberá comprometer los principios pedagógicos definidos en esta especificación.

---

# 5. Problem Statement

La mayoría de las plataformas actuales presentan al menos uno de los siguientes problemas:

- Priorizan la retención del usuario sobre la retención del conocimiento.
- Enseñan reglas gramaticales desconectadas de situaciones reales.
- Introducen vocabulario mediante listas aisladas.
- Dedican muy poco esfuerzo a enseñar pronunciación.
- Evalúan reconocimiento antes que producción.
- Ofrecen experiencias de aprendizaje fragmentadas.
- No enseñan estrategias para aprender un idioma de forma autónoma.

Como consecuencia, muchos estudiantes acumulan conocimientos declarativos sin desarrollar la capacidad de comunicarse con naturalidad.

La plataforma busca resolver este problema diseñando experiencias de aprendizaje orientadas a la adquisición progresiva del idioma.

---

# 6. Product Principles

Los siguientes principios son obligatorios para cualquier funcionalidad incorporada al producto.

## Principle 1 — Language Acquisition over Memorization

El objetivo principal no es memorizar información, sino desarrollar habilidades comunicativas.

La gramática, el vocabulario y los ejercicios son herramientas al servicio de la comunicación.

---

## Principle 2 — Communication before Explanation

El idioma debe aparecer primero en un contexto significativo.

Las explicaciones gramaticales existen para aclarar patrones previamente observados.

---

## Principle 3 — Pronunciation is Fundamental

La pronunciación constituye una habilidad básica y no un contenido avanzado.

Toda palabra nueva deberá ofrecer un modelo claro de pronunciación.

La plataforma enseñará explícitamente técnicas para mejorar la pronunciación y no se limitará a reproducir audio.

---

## Principle 4 — Context before Translation

Las palabras se aprenden dentro de situaciones de comunicación.

La traducción es un apoyo, nunca el mecanismo principal de aprendizaje.

---

## Principle 5 — Active Production

El estudiante debe producir lenguaje desde las primeras lecciones.

La producción incluye escritura, pronunciación y habla.

Reconocer una respuesta correcta no implica ser capaz de producirla.

---

## Principle 6 — Meaningful Repetition

La repetición es esencial para consolidar el aprendizaje.

Cada nueva estructura deberá reaparecer en distintos contextos y actividades distribuidas en el tiempo.

---

## Principle 7 — Progressive Complexity

Cada lección deberá introducir una única dificultad principal.

La complejidad del idioma crecerá de manera gradual.

---

## Principle 8 — Evidence-Based Design

Las decisiones pedagógicas deberán fundamentarse, siempre que sea posible, en evidencia proveniente de:

- Neurociencia del aprendizaje.
- Psicología cognitiva.
- Lingüística aplicada.
- Investigación en adquisición de segundas lenguas.

---

# 7. Product Pillars

Toda experiencia de aprendizaje deberá contribuir al desarrollo equilibrado de estos pilares.

1. Pronunciation
2. Listening
3. Vocabulary
4. Grammar
5. Reading
6. Writing
7. Speaking

Estos pilares representan competencias complementarias y no módulos independientes.

---

# 8. What Makes This Platform Different

La plataforma se diferencia por combinar cuatro enfoques en un único sistema:

- Enseñanza del idioma.
- Enseñanza explícita de técnicas para aprender idiomas.
- Diseño basado en procesos cognitivos.
- Arquitectura de contenido altamente reutilizable.

El estudiante no solo aprenderá inglés.

También desarrollará habilidades para aprender mejor cualquier idioma en el futuro.

---

# 9. Non Goals

El producto no pretende:

- Maximizar el tiempo de permanencia mediante gamificación vacía.
- Enseñar listas extensas de vocabulario descontextualizado.
- Priorizar la memorización sobre la comprensión.
- Introducir reglas gramaticales sin contexto.
- Enseñar pronunciación únicamente mediante repetición de audio.
- Evaluar únicamente mediante preguntas de opción múltiple.
- Convertirse en una enciclopedia gramatical.

Cada nueva funcionalidad deberá evaluarse también por aquello que deliberadamente decidimos no construir.

---

# 10. Success Metrics

El éxito del producto deberá medirse principalmente por indicadores de aprendizaje.

Ejemplos:

- Capacidad para mantener conversaciones acordes al nivel CEFR.
- Retención de vocabulario a largo plazo.
- Mejora progresiva de la pronunciación.
- Dominio de los Learning Objectives.
- Continuidad del aprendizaje mediante repetición espaciada.
- Capacidad del estudiante para producir lenguaje de forma autónoma.

Las métricas de negocio deberán complementar, pero nunca reemplazar, las métricas de aprendizaje.

---

# 11. Design Philosophy

Cada decisión del producto deberá responder a la siguiente pregunta:

> **¿Esta funcionalidad ayuda al estudiante a adquirir el idioma o únicamente a consumir contenido?**

Cuando exista conflicto entre facilidad de implementación y calidad del aprendizaje, deberá priorizarse la experiencia de aprendizaje.

La plataforma no busca enseñar más contenido.

Busca que el estudiante aprenda mejor.

---

# 12. Looking Forward

Este documento establece únicamente la visión del producto.

Las decisiones sobre metodología, arquitectura, contenido y ejecución serán desarrolladas en documentos independientes.

En particular:

- **002 — Language Acquisition Philosophy** definirá los fundamentos científicos y pedagógicos.
- **003 — Learning Methodology** describirá cómo se traducen esos principios en unidades, lecciones y Learning Objectives.
- Las especificaciones técnicas definirán posteriormente el modelo de dominio, el Runtime Engine, el Content Engine y el Learning Engine.

Toda evolución futura del producto deberá preservar los principios establecidos en este documento.  
:::