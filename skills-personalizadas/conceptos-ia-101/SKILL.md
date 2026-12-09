---
name: conceptos-ia-101
description: Los 20 conceptos básicos de IA (redes neuronales, tokens, embeddings, atención, transformers, LLM, ventana de contexto, temperatura, alucinación, prompts, transfer learning, fine-tuning, RLHF, LoRA, cuantización, RAG, bases vectoriales, agentes, cadena de pensamiento, difusión) explicados en llano y aplicados con criterio. Úsala cuando haya que explicar cómo funciona la IA a un cliente o en una demo, escribir contenido divulgativo (posts, reels, guiones, cursos), justificar por qué un bot "se inventa cosas" u "olvida", o decidir entre prompt, RAG, fine-tuning o modelo local en un proyecto.
---

# Conceptos de IA 101

<!--
Origen: texto divulgativo "20 conceptos de IA que debes entender en 2026" pegado por Adrià
el 2026-10-24 (autor desconocido, traducido del inglés). Reescrito y corregido:
el original daba cifras sin confirmar y algunas exageraciones (ver "Correcciones").
-->

Explicación de cada concepto, con analogía y ejemplo, en
[references/conceptos.md](references/conceptos.md).

## Modelo mental en una línea por bloque

1. **Cómo funciona por dentro**: el texto se trocea en **tokens** → cada token pasa a un **embedding** (vector que codifica significado) → capas de **atención** deciden qué palabras importan para cada una → eso apilado es un **transformer**, que es una **red neuronal** con miles de millones de pesos ajustados en el entrenamiento.
2. **Qué es un LLM**: un transformer entrenado a predecir el siguiente token sobre billones de tokens. Gramática, razonamiento y código *emergen* de esa tarea a escala.
3. **Por qué se comporta como se comporta**: solo ve lo que cabe en su **ventana de contexto** (y atiende peor al medio); la **temperatura** regula cuánto se arriesga al elegir; **alucina** porque genera lo plausible, no lo verificado; el **prompt** es la única palanca que tiene el usuario.
4. **Cómo se especializa un modelo**: se parte de uno ya entrenado (**transfer learning**), se reentrena con datos propios (**fine-tuning**), barato con **LoRA**; **RLHF** lo vuelve útil y prudente; la **cuantización** lo encoge para que corra en un portátil.
5. **Cómo se monta un producto real**: **RAG** busca antes de responder, apoyado en una **base vectorial**; un **agente** encadena pensar → actuar con herramientas → observar → repetir; la **cadena de pensamiento** le da espacio para razonar; los **modelos de difusión** generan imagen, vídeo y audio a partir de ruido.

## Cómo explicarlo a un cliente

- Empieza por el síntoma que le preocupa, no por la arquitectura: "se inventa cosas" → alucinación + RAG; "se olvida de lo que le dije" → ventana de contexto; "cada vez responde distinto" → temperatura.
- Una analogía por concepto, no más. Las que mejor funcionan: Google Maps para embeddings, examen a libro abierto para RAG, bici → moto para transfer learning, tinta en agua al revés para difusión.
- Nada de cifras de parámetros: casi ninguna está publicada y quedan viejas en meses.
- Cierra con lo que significa para su negocio (qué datos hay que darle, qué hay que revisar a mano, qué cuesta).

## ¿Prompt, RAG, fine-tuning o modelo local?

| Necesidad | Primera opción | Por qué |
|---|---|---|
| Que responda con el tono/formato que quiero | Prompt con ejemplos | Gratis e inmediato; casi siempre basta |
| Que use datos del cliente que cambian (catálogo, tarifas, normativa, expedientes) | RAG | Se actualiza cambiando documentos, sin reentrenar; cita la fuente |
| Que domine una tarea muy repetitiva y estrecha con miles de ejemplos | Fine-tuning (LoRA) | Solo cuando prompt + RAG no llegan; requiere dataset y mantenimiento |
| Datos sensibles que no pueden salir de la máquina | Modelo local cuantizado (Ollama) | Ver la skill `ciberseguridad-privacidad-101` |
| Que haga cosas (mandar correos, mover ficheros, rellenar CRM) | Agente con herramientas | Con permisos mínimos y revisión humana en lo irreversible |

Regla: probar en ese orden. Fine-tuning para "meterle conocimiento" casi nunca es la respuesta; eso es RAG.

## Correcciones al texto original

- **Parámetros**: el "1,8 billones de GPT-4" es una filtración no confirmada y Anthropic no publica el tamaño de Claude. No darlo como dato.
- **Tokens**: "1 token ≈ 0,75 palabras" vale para inglés. En español salen más tokens por palabra, así que el mismo texto gasta más contexto y cuesta más.
- **Ventanas de contexto**: las cifras del original (4k, 128k, 200k, 1M) son de 2023-2024. Consultar la documentación actual del modelo antes de afirmar un límite.
- **Temperatura**: la API de Anthropic va de 0 a 1; otras llegan a 2. Y en modelos con razonamiento a veces no se puede tocar.
- **Embedding**: es un vector (muchos números) por token o por texto, no "un número".
- **LoRA**: añade matrices pequeñas que se suman a los pesos congelados, no capas "encima" del modelo.
- **Cuantización**: los modelos se sirven normalmente a 16 bits, así que pasar a 4 bits ahorra ~4×, no 8× (el 8× es frente a 32 bits).
- **RLHF**: no es la única vía; hay RLAIF / IA constitucional (lo que usa Anthropic) y métodos como DPO.
- **Cadena de pensamiento**: los modelos de razonamiento actuales ya piensan antes de responder; pedir "paso a paso" ayuda sobre todo con modelos sin ese modo.
- **"Todo producto serio usa RAG" / "nadie entrena desde cero"**: exageraciones. Los grandes laboratorios sí entrenan desde cero, y muchos productos funcionan solo con buenos prompts.
- **"Perdido en el medio"**: los modelos recientes lo sufren menos, pero sigue siendo buena práctica poner lo importante al principio o al final.
