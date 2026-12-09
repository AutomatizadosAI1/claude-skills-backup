# Los 20 conceptos, uno a uno

Formato de cada entrada: qué es · analogía · dónde se nota en la práctica.
Las correcciones respecto al texto original están en el SKILL.md.

## Parte 1 · Cómo funciona la IA por dentro

### 1. Redes neuronales
- **Qué es**: capas de "neuronas" conectadas. Los datos entran por la capa de entrada, se transforman en las capas ocultas y salen como predicción. Cada conexión tiene un **peso** que dice cuánto influye una neurona en la siguiente.
- **Entrenar** = ajustar esos pesos (miles de millones) hasta que la salida acierte.
- **Analogía**: una mesa de mezclas con millones de potenciómetros que se van girando poco a poco hasta que suena bien.
- **En la práctica**: "parámetros" = pesos. Más parámetros suele ser más capacidad, pero también más coste y lentitud.

### 2. Tokenización
- **Qué es**: antes de leer, el modelo parte el texto en **tokens**, trozos que no siempre son palabras: "playing" → "play" + "ing"; una palabra corta y común suele ser un solo token.
- **Por qué**: un vocabulario de palabras completas no aguanta palabras nuevas, erratas ni mezcla de idiomas. Con trozos reutilizables entiende cualquier palabra aunque no la haya visto.
- **En la práctica**: precios, límites y ventana de contexto se miden en tokens. En inglés ~0,75 palabras por token; en español algo menos.

### 3. Embeddings
- **Qué es**: cada token (o cada texto entero) se convierte en un **vector**, una lista de números que sitúa su significado en un espacio.
- **Analogía**: Google Maps de las palabras. "Médico" y "enfermera" quedan cerca; "médico" y "pizza", lejos. El clásico: rey − hombre + mujer ≈ reina.
- **En la práctica**: el modelo no "entiende" como una persona; trabaja con distancias y direcciones. Es la base de la búsqueda semántica, las recomendaciones y el RAG.

### 4. Atención
- **Qué es**: el mecanismo que deja a cada palabra mirar a todas las demás de la frase y decidir cuáles importan para interpretarla.
- **Ejemplo**: en "compró acciones de Apple", "Apple" atiende a "acciones" y "compró" → empresa, no fruta. El embedding solo no resuelve esa ambigüedad.
- **En la práctica**: antes los modelos leían palabra a palabra, lentos y con memoria corta. La atención permite ver la frase entera de golpe; es la idea que desbloqueó la IA actual.

### 5. Transformers
- **Qué es**: la arquitectura de casi todos los modelos actuales (GPT, Claude, Gemini, Llama, Mistral). Viene del artículo de 2017 *Attention Is All You Need*.
- **Flujo**: texto → tokens → embeddings → capas de atención apiladas → salida. Las primeras capas captan gramática; las intermedias, relaciones entre palabras; las profundas, patrones más abstractos.
- **Por qué ganó**: procesa en paralelo, así que entrena muchísimo más rápido en GPU y escala mejor.

## Parte 2 · Cómo funcionan los LLM

### 6. LLM (gran modelo de lenguaje)
- **Qué es**: un transformer entrenado con muchísimo texto (libros, webs, código, foros) con una sola tarea: **predecir el siguiente token**.
- **Lo sorprendente**: repetido billones de veces, de ahí salen gramática, traducción, código y razonamiento sin que nadie se los enseñe explícitamente.
- **En la práctica**: entrenarlo cuesta millones; por eso casi todo el mundo usa uno ya hecho (ChatGPT, Claude, Gemini) vía API.

### 7. Ventana de contexto
- **Qué es**: el máximo de tokens que el modelo ve a la vez: instrucciones + conversación + documentos + su propia respuesta.
- **El matiz**: no lo lee todo igual. Atiende mejor al principio y al final; lo del medio se le escapa más (*lost in the middle*).
- **En la práctica**: ventana grande ≠ memoria perfecta. Explica por qué "olvida" algo que se dijo hace rato. Lo importante, al principio o al final; las conversaciones muy largas, resumirlas o empezar de cero.

### 8. Temperatura
- **Qué es**: el dial de aleatoriedad al elegir el siguiente token. A 0 casi siempre elige el más probable; más alta, se arriesga más; muy alta, se vuelve incoherente.
- **Cuándo baja**: código, extracción de datos, resúmenes, clasificación.
- **Cuándo alta**: lluvia de ideas, textos creativos, variaciones de un anuncio.
- **En la práctica**: explica por qué la misma pregunta da respuestas distintas. Muchas herramientas la fijan por ti.

### 9. Alucinación
- **Qué es**: el modelo afirma algo falso con total seguridad. No miente a propósito: genera lo que *suena* a continuación probable, sin comprobar nada.
- **Típico**: citas de artículos que no existen, funciones de una API que nunca existieron, fechas o cifras inventadas.
- **Remedio**: no fiarse de datos concretos sin verificar; darle las fuentes (RAG, concepto 16); pedir que cite y que diga "no lo sé" cuando no esté en los documentos.

### 10. Ingeniería de prompts
- **Qué es**: cómo se le pide algo. Mismo modelo y misma pregunta dan resultados muy distintos según el planteamiento.
- **Mal**: "Explícame las API". **Bien**: "Explica cómo gestionan la autenticación las API REST, con un ejemplo de código real; soy desarrollador junior."
- **Lo que funciona**: dar contexto (qué estás construyendo y para quién), asignar un rol, enseñar un ejemplo del formato deseado, concretar la salida ("5 opciones en lista numerada"), partir lo complejo en pasos.
- **En la práctica**: no es un truco, es comunicarse con claridad. Es la palanca más barata antes de tocar nada más.

## Parte 3 · Cómo se mejoran los modelos

### 11. Transfer learning (aprendizaje por transferencia)
- **Qué es**: partir de un modelo ya entrenado en algo general y adaptarlo a algo concreto, en vez de empezar de cero.
- **Analogía**: si sabes ir en bici, aprender moto es mucho más rápido.
- **En la práctica**: así se construye casi todo: un laboratorio entrena el modelo base y los demás lo adaptan, ahorrando cómputo y meses.

### 12. Fine-tuning (ajuste fino)
- **Qué es**: la forma concreta de hacer transfer learning: seguir entrenando el modelo con un conjunto de datos pequeño y específico (notas clínicas, contratos, código de un repo).
- **Coste**: reentrenar el modelo entero exige mucha GPU. Por eso existe LoRA.
- **En la práctica**: sirve para estilo, formato o tareas estrechas muy repetidas. Para "que sepa cosas de mi empresa" suele ser mejor RAG.

### 13. RLHF (refuerzo con retroalimentación humana)
- **Qué es**: el paso que convierte un generador de texto en un asistente. El modelo da varias respuestas, personas las ordenan de mejor a peor y el modelo aprende a preferir lo que prefieren ellas. Se repite miles de veces.
- **Resultado**: respuestas más claras, útiles, honestas y seguras.
- **En la práctica**: por eso ChatGPT o Claude se comportan como asistentes y no como autocompletado. Variantes: con feedback de otra IA guiada por principios (IA constitucional) o métodos como DPO.

### 14. LoRA (adaptación de bajo rango)
- **Qué es**: fine-tuning barato. Se congela el modelo original y solo se entrenan unas matrices pequeñas que se suman a sus pesos.
- **Por qué funciona**: los cambios que necesita un ajuste fino suelen ser pequeños; no hace falta reescribir todo.
- **En la práctica**: ajustar en una sola GPU de consumo, guardar un modelo base y cambiar de "adaptador" según la tarea. Es una de las razones del boom de la IA abierta.

### 15. Cuantización
- **Qué es**: guardar cada peso con menos precisión (de 16 o 32 bits a 8 o 4) para que el modelo ocupe menos y corra más rápido.
- **Lo sorprendente**: la pérdida de calidad suele ser pequeña.
- **En la práctica**: es lo que permite correr Llama, Mistral o Qwen en un portátil, una GPU doméstica o un móvil (Ollama, LM Studio). Clave cuando los datos no pueden salir de la máquina.

## Parte 4 · Cómo se construyen los sistemas reales

### 16. RAG (generación aumentada por recuperación)
- **Qué es**: antes de responder, el sistema busca documentos relevantes en una base de conocimiento y se los pasa al modelo como contexto.
- **Analogía**: examen a libro cerrado (de memoria, se equivoca) frente a examen a libro abierto (consulta la fuente).
- **Ventajas**: si los datos cambian basta con actualizar los documentos; responde con información actual; reduce mucho las alucinaciones y permite citar la fuente.
- **En la práctica**: bots de atención al cliente, asistentes legales, buscadores internos. La calidad depende sobre todo de cómo se trocean e indexan los documentos.

### 17. Bases de datos vectoriales
- **Qué es**: donde el RAG guarda los embeddings de cada documento. La pregunta también se convierte en vector y la base devuelve los más cercanos.
- **Por qué**: busca por significado, no por palabras: "tratamiento de enfermedades del corazón" encuentra "protocolos de atención cardiaca".
- **Herramientas**: Pinecone, Qdrant, Weaviate, pgvector (Postgres). Para volúmenes pequeños, pgvector o incluso un fichero bastan.

### 18. Agentes de IA
- **Qué es**: un LLM responde; un agente actúa. Recibe un objetivo y repite el ciclo **pensar → actuar → observar → ajustar** hasta terminarlo.
- **Ejemplo**: agente de programación que lee el fallo, explora el código, propone un arreglo, lanza los tests, ve qué falla y corrige.
- **Herramientas típicas**: búsqueda web, ejecutar código, ficheros, API, correo y calendario, bases de datos.
- **Analogía**: el modelo es el cerebro; las herramientas, las manos.
- **En la práctica**: permisos mínimos y aprobación humana en todo lo irreversible (enviar, pagar, borrar).

### 19. Cadena de pensamiento (chain of thought)
- **Qué es**: dejar que el modelo razone por pasos antes de dar la respuesta final, en vez de saltar directo a ella.
- **Ejemplo**: "un tren va a 60 km/h durante 2,5 h" → fórmula (distancia = velocidad × tiempo) → sustituir → 150 km.
- **En la práctica**: mejora mates, lógica y problemas de varios pasos. Los modelos de razonamiento ya lo hacen solos; con los demás, "razona paso a paso" sigue ayudando.

### 20. Modelos de difusión
- **Qué es**: cómo se generan imágenes (y vídeo, audio, 3D, incluso moléculas). En el entrenamiento se ensucia una imagen real con ruido paso a paso hasta que es estática, y el modelo aprende a deshacerlo.
- **Al generar**: se parte de ruido puro y el modelo lo limpia paso a paso, guiado por el prompt, hasta que aparece la imagen.
- **Analogía**: ver la tinta que se ha disuelto en el agua volver a juntarse en una gota.
- **En la práctica**: Midjourney, Stable Diffusion, Runway, Sora. Explica por qué la misma petición da imágenes distintas (cada una arranca de un ruido diferente) y por qué fijar la "semilla" repite el resultado.

## Resumen para un post o una diapositiva

| # | Concepto | En una frase |
|---|---|---|
| 1 | Redes neuronales | Capas de pesos ajustables que aprenden patrones |
| 2 | Tokenización | El texto partido en trozos reutilizables |
| 3 | Embeddings | El significado convertido en coordenadas |
| 4 | Atención | El contexto decide qué significa cada palabra |
| 5 | Transformers | La arquitectura detrás de casi todo |
| 6 | LLM | Predecir el siguiente token, a escala enorme |
| 7 | Ventana de contexto | Lo que cabe en su memoria de trabajo, y el medio se pierde |
| 8 | Temperatura | El dial entre predecible y creativo |
| 9 | Alucinación | Seguro de sí mismo y equivocado |
| 10 | Ingeniería de prompts | Pedir bien es la primera palanca |
| 11 | Transfer learning | Construir sobre lo que ya existe |
| 12 | Fine-tuning | Especializar un modelo con datos propios |
| 13 | RLHF | Enseñarle a ser útil y prudente |
| 14 | LoRA | Ajuste fino sin arruinarse en GPU |
| 15 | Cuantización | Modelos grandes en máquinas pequeñas |
| 16 | RAG | Buscar primero, responder después |
| 17 | Bases vectoriales | Buscar por significado |
| 18 | Agentes | De responder a hacer |
| 19 | Cadena de pensamiento | Darle espacio para pensar |
| 20 | Difusión | Del ruido a la imagen |
