### Information Architecture

En esta sección se presentan las decisiones que determinan cómo se organiza, nombra, busca y recorre el contenido del landing y de la aplicación móvil, con el fin de que visitantes y usuarios encuentren lo que necesitan sin esfuerzo. Se abordan los Organization Systems, Labeling Systems, SEO Tags and Meta Tags, Searching Systems y Navigation Systems.


#### Organization Systems
&nbsp;

En esta sección se explica cómo se agrupa y ordena la información en las dos experiencias de Viora: el landing informativo y la aplicación móvil. Se aplicó la técnica de Content Organization Steps, que organiza el contenido en tres pasos sucesivos:

1. **Ontology:** listar las piezas críticas de información, es decir, lo que el producto quiere decir.
2. **Taxonomy:** agrupar esas piezas en partes claramente articuladas.
3. **Choreography:** decidir el orden y las rutas por las que el usuario recorre esos grupos.

Las piezas de ambas ontologías se derivan de las User Stories del Product Backlog, de modo que cada elemento de la arquitectura de información tiene un origen trazable en un requisito. En el landing se aplican los tres pasos; en la aplicación móvil, este apartado abarca la ontología y la taxonomía, y los recorridos de tarea se describen en Navigation Systems.

**Landing Page.** La ontología y taxonomía del landing reúnen y estructuran las 22 piezas de información derivadas de las historias US33 a US41 en seis bloques lógicos (ver \autoref{fig:os-landing-ontology}): propuesta de valor, producto y casos de uso, contexto regional de Tacna y caracterización de segmentos, modelos de acceso y planes, presentación institucional de ArcadiaDevs, y zona de conversión final con pie de página regulatorio:

1. Propuesta: Hero, propuesta de valor, problema y solución.
2. Producto: Features, Use Cases y video del producto.
3. Contexto y segmentos: cosechas de Tacna, productor y gestor técnico, cada uno con sus beneficios.
4. Acceso: Plan Productor, Plan Cooperativa y código de cooperativa para socios.
5. Institucional: equipo, ArcadiaDevs y video del equipo.
6. Conversión, legal y navegación global: CTA final, descarga de la aplicación, términos, privacidad, idioma y footer.

\begin{figure}[H]
\caption{Ontología y taxonomía de información del Landing Page de Viora.} \label{fig:os-landing-ontology}
\centering
\begin{minipage}[b]{0.48\textwidth}
\centering
\includegraphics[width=\linewidth,height=0.30\textheight,keepaspectratio]{report/assets/organization-systems/landingpage-ontology.png}
\caption*{(a) Ontología de contenidos.} \label{fig:os-landing-ontology-a}
\end{minipage}
\hfill
\begin{minipage}[b]{0.48\textwidth}
\centering
\includegraphics[width=\linewidth,height=0.30\textheight,keepaspectratio]{report/assets/organization-systems/landingpage-taxonomy.png}
\caption*{(b) Taxonomía en seis bloques.} \label{fig:os-landing-taxonomy}
\end{minipage}
\caption*{\textit{Nota.} Estructuración de piezas de contenido y agrupación taxonómica del sitio web. Elaboración propia.}
\end{figure}

La coreografía del visitante, que se observa en la \autoref{fig:os-landing-choreography}, ordena los bloques en un recorrido de scroll que va del problema a la solución, luego a los segmentos, al modelo de acceso y al equipo. El CTA de cosechas de Tacna sirve de puente hacia los segmentos, y el recorrido termina en el área de conversión y el footer. Sobre ese recorrido principal se definen rutas transversales:

- El menú desplegable y el selector de idioma están disponibles desde cualquier punto.
- La acción de descarga aparece de forma redundante e intencional en el Hero, en el modelo de acceso y en el área de conversión final.
- Cada caso de uso enlaza con la funcionalidad que lo resuelve, sin repetir su explicación.
- Cada segmento lleva directamente a su plan.

El landing no incluye formulario de contacto: todo el proceso de alta ocurre en la aplicación y se explica en el propio landing.

\begin{figure}[H]
\caption{Landing Page Visitor Choreography de Viora.} \label{fig:os-landing-choreography}
\centering
\includegraphics[width=0.75\textwidth,height=0.38\textheight,keepaspectratio]{report/assets/organization-systems/landingpage-choreography.png}
\caption*{\textit{Nota.} Recorrido de desplazamiento y rutas transversales de navegación del visitante. Elaboración propia.}
\end{figure}

**Mobile Application.** Como se observa en la \autoref{fig:os-mobile-ontology}, la ontología de la aplicación móvil reúne 84 piezas de información derivadas de las historias US01 a US32, US42 y US43, agrupadas según las épicas a las que pertenecen. Cada pieza indica la historia de la que proviene; por ejemplo, la ventana y fecha límite de aclareo proviene de la US27. Las historias del landing (US33 a US41), las historias técnicas y los spikes no forman parte de esta ontología, porque no representan información que el usuario vea en la aplicación.

\begin{figure}[H]
\caption{Mobile App Ontology de Viora.} \label{fig:os-mobile-ontology}
\centering
\includegraphics[width=0.75\textwidth,height=0.38\textheight,keepaspectratio]{report/assets/organization-systems/mobile-app-ontology.png}
\caption*{\textit{Nota.} Catálogo estructurado de piezas de información para la experiencia móvil. Elaboración propia.}
\end{figure}

La taxonomía, que se observa en la \autoref{fig:os-mobile-taxonomy}, reorganiza esas mismas 84 piezas, sin agregar ni duplicar ninguna, en ocho secciones navegables detalladas en la \autoref{tab:ia-mobile-taxonomy}.

\begin{figure}[H]
\caption{Mobile App Taxonomy de Viora.} \label{fig:os-mobile-taxonomy}
\centering
\includegraphics[width=0.88\textwidth,height=0.28\textheight,keepaspectratio]{report/assets/organization-systems/mobile-app-taxonomy.png}
\caption*{\textit{Nota.} Reorganización taxonómica en ocho secciones navegables por rol de usuario. Elaboración propia.}
\end{figure}

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.28\textwidth} p{0.24\textwidth} p{0.43\textwidth}}
\caption{Taxonomía de la aplicación móvil de Viora por rol y sección.} \label{tab:ia-mobile-taxonomy} \\
\hline
\textbf{Sección} & \textbf{Rol} & \textbf{Subgrupos} \\
\hline
\endfirsthead
\hline
\textbf{Sección} & \textbf{Rol} & \textbf{Subgrupos} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{3}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
Identity and Account & Productor y gestor & Access; Profile and Settings (incluye el idioma de la aplicación). \\
Subscription and Membership & Productor y gestor & Producer Access; Cooperative Admin. \\
Plot Management & Productor & Plot Registration; Plot Inventory. \\
Field Monitoring & Productor & Sensor Nodes; Microclimate and Forecast; Field Alerts. \\
Alternate Bearing and Winter Chill & Productor & Harvest History and BBI; Winter Chill; ENSO Risk. \\
Fruit Load and Thinning & Productor & Field Sampling (Offline); Load Assessment; Thinning. \\
Campaign Close and Reports & Productor y gestor & Harvest Settlement; Technical Reports. \\
Cooperative Intelligence & Gestor & Territorial Risk; Intake Forecast. \\
\end{longtable}
\endgroup

Respecto a la ontología, la taxonomía introduce dos reubicaciones. Las cuatro piezas de la US12 (matriz de riesgo territorial, sector actual por GPS, selección manual de sector y semáforo con contadores) pertenecen a la épica de parcelas, pero se ubican en Cooperative Intelligence, porque son vistas de trabajo del gestor y comparten contexto con el semáforo reactivo de la US31. Además, las piezas de internacionalización de la US42 (idioma de la aplicación y formatos regionales) se integran en Profile and Settings, dentro de Identity and Account, porque son preferencias de la cuenta.

**Sistemas de organización visual.** Según la naturaleza de cada grupo de información, se aplica uno de tres sistemas de organización visual, como se detalla en la \autoref{tab:ia-visual-org}:

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.18\textwidth} p{0.24\textwidth} p{0.28\textwidth} p{0.24\textwidth}}
\caption{Sistemas de organización visual aplicados en Viora.} \label{tab:ia-visual-org} \\
\hline
\textbf{Sistema} & \textbf{Landing Page} & \textbf{Aplicación móvil} & \textbf{Sustento} \\
\hline
\endfirsthead
\hline
\textbf{Sistema} & \textbf{Landing Page} & \textbf{Aplicación móvil} & \textbf{Sustento} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{4}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
Jerárquico (visual hierarchy) & Hero, Features, planes de acceso y Equipo: un mensaje principal con detalles subordinados. & Pantallas de inicio por rol, detalle de parcela y lectura de carga frutal: el dato principal domina y el contexto se subordina. El tipo de card distingue el rol de cada bloque: Elevated para lotes, Filled para métricas y Outlined para alertas. & El usuario necesita captar lo esencial de un vistazo antes de profundizar, especialmente en campo, donde la atención es breve. \\
Secuencial (step-by-step) & Recorrido de scroll del problema a la solución, casos de uso (problema, módulo, resultado) y transición animada entre segmentos. & Registro y rol (US01, US43), suscripción con pago (US06), delimitación de parcela con GPS (US09), muestreo de cuajado árbol por árbol (US24), prescripción y registro de aclareo (US27, US28) y cierre de campaña (US29, US30). & Son tareas con un orden obligatorio, donde saltar un paso invalida el resultado; guiarlas paso a paso reduce errores y, en el muestreo, permite avanzar sin conexión. \\
Matricial & Comparación de planes de acceso según características. & Matriz de riesgo territorial y semáforo por sector (US12, US31), series temporales de sensores por variable y rango (US17), historial de campañas frente al BBI (US20) y proyección de acopio de aceituna verde y negra (US32). & La información tiene dos dimensiones que el usuario necesita cruzar para decidir, como sector frente a nivel de riesgo o campaña frente a producción. \\
\end{longtable}
\endgroup

**Esquemas de categorización.** De forma complementaria, el contenido se clasifica con cuatro esquemas, según cómo busca el usuario cada tipo de información (ver \autoref{tab:ia-cat-schemes}):

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.18\textwidth} p{0.40\textwidth} p{0.37\textwidth}}
\caption{Esquemas de categorización de contenidos en Viora.} \label{tab:ia-cat-schemes} \\
\hline
\textbf{Esquema} & \textbf{Dónde se aplica} & \textbf{Sustento} \\
\hline
\endfirsthead
\hline
\textbf{Esquema} & \textbf{Dónde se aplica} & \textbf{Sustento} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{3}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
Cronológico & Historial de campañas y cálculo del BBI (US20), series temporales de 24 horas, 7 días y 30 días (US17), pronóstico a 7 días (US19), acumulación de frío de la temporada invernal (US22), ventana de aclareo con fecha límite (US27) y bitácora de la parcela (US28). & El productor piensa en campañas y temporadas: la vecería solo se entiende al comparar años sucesivos, y las intervenciones dependen de ventanas fenológicas con fecha. \\
Por tópicos & Las ocho secciones de la taxonomía móvil (parcelas, monitoreo, alternancia y frío, carga y aclareo, cierre, entre otras) y los bloques del landing. & Cada sección responde a un tipo de decisión distinto, y el usuario llega buscando un tema, no una función aislada. \\
Por audiencia & Separación de la aplicación por rol (productor y gestor), la sección exclusiva del gestor (Cooperative Intelligence), el subgrupo Cooperative Admin de Subscription and Membership y, en el landing, los segmentos y planes diferenciados para productor y cooperativa. & Los dos segmentos tienen objetivos distintos: el productor gestiona su parcela y el gestor supervisa el territorio y la cartera de socios. \\
Alfabético & Padrón de socios de la cooperativa (US08), selección manual de sector (US12), selector de variedad de olivo (US09) y selector de idioma (US42). & Se reserva para listas de nombres propios donde el usuario ya conoce el elemento que busca; en el resto de la aplicación, el orden alfabético no aporta significado. \\
\end{longtable}
\endgroup

#### Labeling Systems
&nbsp;

Viora utiliza etiquetas breves y consistentes que permiten anticipar el contenido o la acción de cada elemento. Se mantiene el vocabulario de las Style Guidelines y se asocia cada etiqueta con los grupos definidos en Organization Systems. Los nombres de navegación pueden agrupar varios conceptos: no es necesario convertir cada entidad del dominio en una pestaña. Las dos implementaciones móviles, Kotlin y Flutter, comparten las etiquetas y diferencian el contenido según el rol autenticado.

**Landing Page.** Las etiquetas del menú remiten a secciones del mismo documento; los botones describen su destino. Se propone el siguiente vocabulario para concretar los bloques de Organization Systems:

| Etiqueta | Información o acción asociada |
|:-----------------------------|:---------------------------------------------------------------------|
| Inicio | Propuesta de valor, problema de la vecería y solución. |
| Producto | Funcionalidades, casos de uso y video About the Product. |
| Para quién | Contexto de Tacna y beneficios para productores y gestores técnicos. |
| Planes | Plan Productor y Plan Cooperativa, condiciones de acceso y tarifas en PEN. |
| Equipo | ArcadiaDevs, integrantes y video About the Team. |
| Descargar app | Acceso al medio de distribución móvil disponible. |
| Ver Plan Productor / Ver Plan Cooperativa | Desplazamiento desde cada segmento a su modalidad de acceso. |
| Canjear código | Remite a la aplicación para canjear el código de activación que la cooperativa entrega a sus socios; el socio no paga de forma individual y, al canjearlo, decide si comparte sus lotes con la cooperativa. |
| Términos y condiciones / Privacidad | Documentos legales correspondientes. |
| Español / English | Selección del idioma del contenido. |

No se utiliza “Contacto” como destino de un formulario, porque la organización del landing establece que el alta ocurre en la aplicación y no contempla ese formulario.

**Aplicaciones móviles.** Se adopta “Lotes” como etiqueta de navegación, según Style Guidelines. En esta interfaz, un lote corresponde a la parcela registrada; no representa un fundo completo ni una agrupación adicional de parcelas. En la documentación técnica se conserva el término parcela. Esta equivalencia evita introducir una jerarquía inexistente.

De forma análoga, “Sector” designa la zona territorial del valle en la que se ubica un lote (por ejemplo, La Yarada Baja o Los Palos); no designa una subdivisión interna del lote. El productor, en la hoja de selección de sector, y el gestor, en el mapa de riesgo y en el acopio, ven los mismos nombres de sector, tomados de un único catálogo. Por su parte, “lote” conserva un solo significado, el de parcela: los grupos de códigos que genera la cooperativa se denominan “emisiones” y no “lotes de códigos”, para no mezclar ambos conceptos.

| Etiqueta | Asociación y criterio de uso |
|:-----------------------------|:---------------------------------------------------------------------|
| Inicio | Resumen y accesos a las tareas del rol. |
| Lotes | Inventario de parcelas del productor; cada elemento abre su detalle. |
| Sector | Zona territorial del valle en la que se ubica un lote. Se muestra como atributo del lote y como unidad de agrupación del riesgo territorial y del acopio. |
| Elegir sector / Guardar sector | Acciones del productor sobre el detalle del lote. La hoja propone el sector que corresponde al contorno y ofrece los demás sectores del valle en orden alfabético. |
| Sin sector | Estado de un lote al que aún no se le asignó sector; se acompaña de la acción “Elegir sector”. Mientras persista, la cooperativa no puede ubicar el lote en su mapa de riesgo. |
| Plan | Evaluación de carga y prescripción de aclareo por lote y campaña. Se distingue de “Suscripción”. |
| Bitácora | Registros de muestreo, aclareo y cosecha asociados a un lote y una campaña. |
| Muestreo de cuajado | Ronda de observaciones de árboles, brotes y frutos. “Registrar muestreo” inicia la captura. |
| Carga frutal | Evaluación calculada a partir de los insumos agronómicos; no equivale al pesaje real de cosecha. |
| Prescripción | Porcentaje de remoción y ventana de aclareo calculados por el sistema. |
| Registrar aclareo | Fecha y porcentaje realmente ejecutados por el productor. |
| Ventana de aclareo | Estado y fecha límite informados por el sistema. Una fecha vencida se acompaña de la advertencia correspondiente. |
| Cosecha / Registrar cosecha | Kilogramos de la campaña, diferenciados en aceituna verde y negra cuando corresponda. |
| Cerrar campaña | Confirmación del cierre productivo; se diferencia del registro retrospectivo de cosechas. |
| Alternancia / Índice BBI | El primer término identifica el fenómeno; el segundo, su indicador numérico. La ayuda explica que alternancia también se conoce como vecería. |
| Frío acumulado | Acumulación de frío de la temporada evaluada, con su unidad y período. |
| Clima | Series agroclimáticas y pronóstico, mostrando fuente y fecha de actualización. |
| Nodos virtuales | Dispositivos lógicos vinculados al lote; sus lecturas sintéticas se identifican como “Datos simulados”. |
| Riesgo territorial | Priorización de parcelas de la cooperativa por su situación agronómica y climática, con alternancia Mapa / Lista y filtro por nivel de riesgo. |
| ¿En qué sector estás? | Selección manual del sector del gestor cuando no hay GPS o permiso de ubicación. Si el permiso está activo, “Permitir ubicación” abre el mapa en el sector donde se encuentra. |
| Detalle del sector | Parcelas de un sector ordenadas por prioridad, con el contador de parcelas en nivel Crítico sobre el total del sector (por ejemplo, 5 de 18) y el resto agrupado por nivel. |
| Parcela del socio | Vista de solo lectura de una parcela supervisada: carga frutal, prescripción vigente y contacto por llamada y WhatsApp. Desde aquí se abre el expediente técnico. |
| Acopio | Proyección agregada de aceituna verde y negra para la campaña, con cobertura de muestreo y desglose por sector. Un sector sin muestreo se indica como “sin cifra”. |
| Socios | Padrón de productores de la cooperativa con su estado (“Vinculado” o “Por activar”) y datos de membresía autorizados. Muestra el cupo de la licencia y da acceso a Códigos. |
| Cupo de la licencia / Plazas | Plazas ocupadas y libres de la licencia (por ejemplo, 48 de 60), junto con las hectáreas contratadas. Una plaza corresponde a un socio; no equivale a una hectárea ni a una parcela. |
| Códigos / Códigos por canjear | Códigos de activación emitidos por la cooperativa, con filtro por estado (“Por canjear”, “Canjeados” y “Vencidos”) y agrupados por emisión. “Códigos por canjear” es el acceso rápido desde Socios. |
| Generar códigos | Hoja para definir cantidad, hectáreas por código y vencimiento (7, 15 o 30 días); anticipa el cupo resultante. El botón incluye la cantidad, por ejemplo “Generar 5 códigos”. |
| Copiar / Compartir por WhatsApp | Acciones sobre los códigos generados: se copian uno por uno o se comparten por WhatsApp. |
| Revocar código | Acción sobre un código “Por canjear”; la plaza vuelve a la membresía. Requiere confirmación. Si el socio ya lo canjeó, se informa y no se revoca. |
| Expediente técnico | Documento PDF de trazabilidad agronómica; “Descargar PDF” expresa la acción. |
| Suscripción | Modalidad de acceso (Plan Productor o membresía cooperativa), estado y vigencia. |
| Código de cooperativa | Código de activación que entrega la cooperativa. El productor lo canjea desde Suscripción (“Tengo un código de cooperativa”); el gestor lo escribe al crear su cuenta (código GEST). |
| Canjear código | Acción que valida el código con la cooperativa. Si está vencido o ya fue canjeado, se informa “Código no válido” y se ofrece “Probar otro código”. |
| Compartir con tu cooperativa | Pantalla de aceptación previa a la activación: indica qué verá la cooperativa (lotes, sector de cada lote y alertas de riesgo) y qué no (pagos y datos de cuenta). Las acciones son “Aceptar y activar” y “No aceptar”. |
| Compartiendo con [cooperativa] / Dejar de compartir | Estado de la membresía cooperativa y acción para retirar el acceso de la cooperativa a los lotes y alertas del productor. Los datos que ya registró siguen siendo suyos. |
| Cuenta / Idioma | Perfil, preferencias y gestión del acceso. |
| Lote archivado | Parcela retirada del inventario activo que conserva su historial. |

Los estados se presentan con texto además de color. Para el semáforo se proponen “Óptimo”, “Moderado” y “Crítico”, acompañados del motivo comunicado por el sistema, como sobrecarga o riesgo climático. “Sobrecarga” no sustituye el nombre de todo el nivel crítico. “Sin datos suficientes” indica ausencia de una evaluación válida y no se interpreta como riesgo óptimo.

En los muestreos se distingue “Pendiente de sincronizar” de “Sincronizado”; un registro guardado localmente no se presenta como recibido por el servidor. El índice BBI muestra “Historial insuficiente” cuando no se cumple el mínimo de campañas históricas de US20. La proyección de acopio muestra “Preliminar” y la cobertura cuando menos del 50 % de parcelas ha completado el muestreo, según US32.

Los estados de socios, códigos y sectores también combinan texto y color. El padrón distingue “Vinculado” de “Por activar”, y cada código se muestra como “Por canjear”, “Canjeado” o “Vencido”; un código revocado sale de la lista y la plaza vuelve a la membresía. “Cupo excedido” aparece al generar códigos cuando la cantidad pedida supera las plazas libres. Un lote sin sector se muestra como “Sin sector” y nunca con un sector supuesto: el sector propuesto por la aplicación solo se asigna cuando el productor toca “Guardar sector”. Si el sector se guardó sin conexión, se marca “Pendiente de sincronizar”, igual que un muestreo local. En el acopio, un sector sin muestreo se muestra como “sin cifra” y no como cero.

El vocabulario se localiza en español e inglés conforme a US42. Se permite explicar un término agronómico mediante un sinónimo en la ayuda, sin cambiar el nombre del mismo destino entre pantallas. Los iconos acompañan las etiquetas; las unidades, fechas y nombres de lote y campaña aportan el contexto necesario para interpretar los datos.

#### SEO Tags and Meta Tags
&nbsp;

El alcance de Viora comprende una Landing Page pública, dos implementaciones de la aplicación móvil con funcionalidades por rol y un Backend API. El modelo de contenedores del AV1 no define una Web Application transaccional independiente; por ello, ese apartado del enunciado no aplica al alcance actual. Los servicios REST y las pantallas móviles no se presentan como páginas web con metadatos SEO.

**Metadatos del sitio público.** Se definen los siguientes valores en español para el documento principal y los documentos legales. Producto, segmentos, planes y equipo son secciones de una misma landing: sus anclas no requieren títulos y descripciones de página independientes.

**Landing Page.**

- **Title:** Viora: gestión del olivar y aclareo guiado
- **Meta Description:** Gestiona tus parcelas de olivo, registra muestreos y consulta orientación de aclareo con Viora. Conoce las opciones para productores y cooperativas.
- **Meta Keywords:** olivo, vecería, alternancia productiva, aclareo, carga frutal, cooperativas, Tacna
- **Meta Author:** ArcadiaDevs

**Términos y condiciones.**

- **Title:** Términos y condiciones de uso | Viora
- **Meta Description:** Consulta los términos y condiciones de uso de Viora y las condiciones de acceso a sus servicios para productores y cooperativas olivícolas.
- **Meta Keywords:** Viora, términos y condiciones, servicios
- **Meta Author:** ArcadiaDevs

**Privacidad.**

- **Title:** Política de privacidad | Viora
- **Meta Description:** Consulta la política de privacidad de Viora y la información sobre el tratamiento de datos personales de sus usuarios.
- **Meta Keywords:** Viora, privacidad, datos personales
- **Meta Author:** ArcadiaDevs

Se incluye Keywords para cumplir el enunciado, aunque Google Search no utiliza esa etiqueta para indexación o posicionamiento. Title y Description se redactan de forma concisa y acorde con el contenido, con 42 y 148 caracteres respectivamente, para favorecer que se muestren sin truncarse en los resultados de búsqueda. Fuente: [Google Search Central, metadatos admitidos](https://developers.google.com/search/docs/crawling-indexing/special-tags).

Para compartir la landing se establecen `og:title` = “Viora: gestión del olivar y aclareo guiado”, `og:description` = la descripción de la landing, `og:type` = `website` y `og:locale` = `es_PE`. La URL canónica, `og:url` y la URL absoluta de `og:image` se completarán con el dominio definitivo y el recurso de marca aprobado. La versión inglesa debe localizar también sus metadatos y declarar el idioma correcto del documento.

La privacidad de los datos de cuenta y parcelas depende de la autenticación y autorización del sistema. Las directivas de indexación no sustituyen estos controles.

**Elementos ASO.** La identidad pública propuesta es “Viora”, para productores y gestores. Kotlin y Flutter son implementaciones tecnológicas, no aplicaciones separadas por audiencia. Las fichas de distribución que se utilicen deben describir las capacidades de ambos roles. En el AV1 la distribución de pruebas está definida mediante Firebase App Distribution; los valores de la \autoref{tab:ia-aso-elements} definen la ficha que se utilizará cuando la aplicación se publique en tienda.

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.28\textwidth} p{0.67\textwidth}}
\caption{Elementos ASO propuestos para Viora.} \label{tab:ia-aso-elements} \\
\hline
\textbf{Elemento solicitado} & \textbf{Valor propuesto} \\
\hline
\endfirsthead
\hline
\textbf{Elemento solicitado} & \textbf{Valor propuesto} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{2}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
App Title & Viora \\
App Subtitle & Gestión del olivar y aclareo \\
App Keywords & olivo, vecería, muestreo, carga frutal, cosecha, cooperativa, acopio \\
App Description & Viora acompaña a productores olivícolas y gestores técnicos en el seguimiento de sus parcelas y campañas. Registra muestreos de cuajado sin conexión y sincronízalos cuando recuperes cobertura. Consulta evaluaciones de carga frutal, prescripciones de aclareo, historial de cosechas e índice de alternancia cuando existan datos suficientes. Como gestor, revisa el riesgo territorial y las proyecciones de acopio de tu cooperativa. Las consultas actualizadas y los cálculos del servidor requieren conexión. En la versión académica, la telemetría de nodos virtuales utiliza datos simulados. \\
\end{longtable}
\endgroup

La adaptación a cada tienda respeta sus campos reales, como se expone en la \autoref{tab:ia-aso-stores}:

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.22\textwidth} p{0.73\textwidth}}
\caption{Adaptación de metadatos ASO por tienda de aplicaciones.} \label{tab:ia-aso-stores} \\
\hline
\textbf{Tienda} & \textbf{Aplicación de los valores} \\
\hline
\endfirsthead
\hline
\textbf{Tienda} & \textbf{Aplicación de los valores} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{2}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
Google Play & App name: “Viora” (máx. 30 caracteres). Short description: “Muestreo, aclareo y seguimiento del olivar para productores y cooperativas.” (máx. 80). Full description: el texto de App Description (máx. 4000). Los términos relevantes se incorporan naturalmente en las descripciones. \\
Apple App Store & Name: “Viora” (máx. 30). Subtitle: el texto propuesto (máx. 30). Keywords: la lista propuesta (máx. 100). Description: el texto propuesto (máx. 4000). Esta ficha es condicional y no amplía el despliegue Android del AV1. \\
\end{longtable}
\endgroup

Las restricciones de tienda se verificaron en [Google Play Console](https://support.google.com/googleplay/android-developer/answer/9859152?hl=en-GB) y [Apple Developer](https://developer.apple.com/app-store/product-page/). Los textos describen capacidades y condiciones de uso sin prometer eliminar la vecería ni completar todo muestreo en un tiempo garantizado.

#### Searching Systems
&nbsp;

Viora ofrece búsqueda contextual dentro de los inventarios y registros, junto con filtros apropiados para cada consulta. No se plantea un buscador universal sobre todos los datos. Las opciones de la \autoref{tab:ia-search-systems} concretan decisiones de interfaz sobre la información requerida por las historias de usuario.

**Landing Page.** Por su extensión y recorrido secuencial, el sitio no necesita un buscador interno. El menú por secciones, los enlaces entre casos de uso y funcionalidades y los accesos desde cada segmento a su plan permiten localizar la información. Los documentos legales se encuentran en el pie de página.

**Aplicaciones móviles.** Solo se consultan registros autorizados para la cuenta y el rol. El contexto de lote y campaña se mantiene visible y puede preseleccionarse cuando la consulta se abre desde su detalle.

\begingroup
\small
\renewcommand{\arraystretch}{1.08}
\linespread{1.0}\selectfont
\begin{longtable}{p{0.25\textwidth} p{0.40\textwidth} p{0.30\textwidth}}
\caption{Sistemas de búsqueda contextual y filtros en la aplicación móvil.} \label{tab:ia-search-systems} \\
\hline
\textbf{Consulta y respaldo} & \textbf{Medio y filtros propuestos} & \textbf{Presentación y orden} \\
\hline
\endfirsthead
\hline
\textbf{Consulta y respaldo} & \textbf{Medio y filtros propuestos} & \textbf{Presentación y orden} \\
\hline
\endhead
\hline
\endfoot
\hline
\multicolumn{3}{l}{\footnotesize\textit{Nota.} Elaboración propia.} \\
\endlastfoot
Lotes del productor (US09–US11) & Nombre del lote; variedad registrada; activos o archivados. El filtro de variedad ofrece las variedades registradas en el sistema: Arbequina, Criolla, Manzanilla y Sevillana. & Tarjetas con nombre, variedad y estado; orden alfabético por nombre. \\
Historial de cosechas e índice BBI (US20, US21) & Selección de lote y año de campaña. & Campañas recientes primero, con año y volumen. La serie comparativa y el BBI se muestran con contexto y estado de suficiencia del historial. \\
Muestreos y árboles evaluados (US24, US25) & Lote, campaña, fecha y estado de sincronización; identificación del árbol dentro de la ronda. & Rondas recientes primero y detalle de árboles, brotes y frutos; estado local o sincronizado visible. \\
Plan de aclareo (US26–US28) & Selección de lote y campaña para consultar evaluación, prescripción y registros de ejecución. & Carga, porcentaje prescrito, fecha límite y labores registradas, distinguiendo lo calculado de lo ejecutado. \\
Nodos virtuales y clima (US13–US19) & Lote y nodo; selección de variable y períodos de 24 horas, 7 días o 30 días para las series. & Inventario por nombre o identificador; series gráficas en orden temporal ascendente, con unidades, fuente y actualización. El pronóstico se presenta aparte, por días. \\
Cartera y riesgo territorial del gestor (US08, US12, US31) & Nombre de socio; sector territorial y nivel de riesgo en la vista de parcelas. & Padrón de socios alfabético; mapa o matriz territorial por sector y prioridad. El riesgo se atribuye a la parcela o sector evaluado. \\
Acopio cooperativo (US32) & Selección de campaña; lectura diferenciada de aceituna verde y negra. & Resumen de tonelaje y cobertura de muestreo. Se advierte cuando la estimación es preliminar. \\
Expediente técnico (US30) & Selección de lote y campaña dentro del alcance autorizado. & Identificación de lote y campaña y acción para obtener el PDF. No se busca texto dentro del archivo. \\
\end{longtable}
\endgroup

Los campos de búsqueda por nombre ignoran diferencias de mayúsculas y tildes. Los filtros aplicados permanecen visibles y pueden retirarse individualmente o mediante “Limpiar filtros”. La pantalla informa cuántos resultados coinciden y conserva la búsqueda al volver desde un detalle.

Se distinguen tres situaciones: “No hay registros” cuando todavía no existe información, “Sin resultados” cuando los filtros no encuentran coincidencias y “No se pudo actualizar” cuando falla la consulta. Ninguna se representa como una lista vacía sin explicación. Las series sin lecturas y los indicadores sin insumos suficientes se muestran como datos no disponibles, nunca como valores cero.

Sin conexión, la búsqueda se limita a los datos autorizados ya almacenados en el dispositivo y a los muestreos locales. La interfaz informa esa limitación y la última actualización. No promete consultar el historial completo ni obtener resultados nuevos del servidor. El alcance offline garantizado por US24 es la captura de muestreos y su sincronización posterior; no se extiende automáticamente a cosechas, pagos o generación de prescripciones.

#### Navigation Systems
&nbsp;

La navegación conecta los bloques de Organization Systems con las tareas del visitante, productor y gestor. Las dos implementaciones móviles mantienen el mismo significado de destinos y las mismas restricciones de acceso por rol. Las ocho secciones de la taxonomía organizan contenido; no obligan a mostrar ocho destinos principales.

**Landing Page.** El visitante recorre la propuesta y el problema, las funcionalidades y los casos de uso, el contexto y los segmentos, las modalidades de acceso, el equipo y la conversión final. El menú permite saltar a Inicio, Producto, Para quién, Planes y Equipo. Descargar app permanece como acción de conversión en el hero, el bloque de acceso y el cierre. Los casos de uso enlazan a su funcionalidad y cada segmento a su plan. El selector Español / English mantiene el acceso a la versión elegida; el footer permite abrir Términos y condiciones y Privacidad.

En pantallas estrechas, el menú se despliega sin cambiar los destinos. Los enlaces internos llevan al encabezado de la sección y los enlaces legales permiten volver mediante la navegación del navegador. La descarga remite al canal efectivamente habilitado, sin mostrar como disponibles tiendas en las que el producto aún no está publicado. El registro y la contratación se realizan desde la aplicación.

**Aplicación: experiencia del productor.** Se conservan los cuatro destinos inferiores establecidos en Style Guidelines:

| Destino | Contenido y recorrido |
|:-----------------------------|:---------------------------------------------------------------------|
| Inicio | Resumen contextual de lotes, clima, alertas y estado de sincronización; cada resumen permite abrir el detalle correspondiente. |
| Lotes | Inventario, registro y detalle de parcela. Desde el detalle se accede a nodos virtuales, clima, historial, BBI, frío acumulado, expediente de campaña y asignación del sector del lote. |
| Plan | Selección de lote y campaña, evaluación de carga y prescripción de aclareo. Permite abrir el registro de la labor ejecutada. |
| Bitácora | Muestreos, registros de aclareo y cosechas, con lote y campaña visibles. Incluye el acceso a registrar muestreo y a los flujos de cosecha y cierre. |

Cuenta se abre desde el encabezado y agrupa perfil, idioma y Suscripción; no introduce una quinta pestaña. Suscripción reúne el Plan Productor y, cuando existe, la membresía cooperativa. Las rutas hacia un mismo registro reutilizan su detalle y conservan el contexto de origen. “Plan” corresponde al manejo agronómico, mientras que la modalidad comercial, el código de cooperativa y lo que se comparte con la cooperativa se consultan en Suscripción.

**Membresía cooperativa.** Tras crear la cuenta, el recorrido conduce a Suscripción para activar el acceso: el productor paga su plan o canjea el código que le entregó su cooperativa. Con un código vigente, la aplicación no activa el plan de inmediato, sino que abre Compartir con tu cooperativa, donde se explica qué verá la cooperativa y qué no (US07 y US45). El acceso se activa solo cuando el productor toca “Aceptar y activar”; si elige “No aceptar”, el código no se canjea, no se comparte ningún dato y regresa a Suscripción. Con la membresía activa, Suscripción muestra con qué cooperativa se comparte y ofrece “Dejar de compartir”, que abre una hoja con las consecuencias antes de confirmar (US46). Ninguna de estas rutas agrega una pestaña ni un destino nuevo.

**Sector del lote.** El sector se asigna desde el detalle del lote (US47). Si el campo muestra “Sin sector”, “Elegir sector” abre una hoja que propone el sector correspondiente al contorno y ofrece los demás en orden alfabético; “Guardar sector” confirma la elección y el detalle muestra el sector asignado. Si el contorno no coincide con ningún sector conocido, el productor elige de la lista. Sin conexión, la asignación se conserva en el teléfono hasta sincronizarse.

**Aplicación: experiencia del gestor.** El gestor utiliza la misma barra inferior de cuatro destinos, con contenido propio de su rol: Inicio, Riesgo territorial, Acopio y Socios. Esta agrupación concreta las áreas compartidas y exclusivas de la taxonomía. Inicio resume el estado de la organización y sus tarjetas abren el destino correspondiente (riesgo territorial, acopio y cupo de la licencia); Riesgo territorial abre el mapa o la lista, los sectores y el detalle autorizado de parcela; Acopio permite revisar la campaña y sus proyecciones, con su desglose por sector; Socios reúne el padrón, el cupo de la licencia y el acceso a Códigos; al igual que en la experiencia del productor, Cuenta se abre desde el encabezado y contiene perfil e idioma. Los expedientes se abren desde el contexto de la parcela y campaña, conforme a US30.

**Sectores y riesgo territorial.** Riesgo territorial se recorre de lo general a lo particular: sector, parcelas del sector y parcela de un socio (US12 y US31). La primera vez, una hoja solicita el permiso de ubicación para abrir el mapa en el sector donde se encuentra el gestor (“Permitir ubicación”); sin GPS o sin permiso, el gestor elige su sector con “¿En qué sector estás?”. La vista ofrece la alternancia Mapa / Lista y los filtros por nivel de riesgo. Al abrir un sector, Detalle del sector indica cuántas parcelas están en nivel Crítico y las ordena por prioridad; el resto se agrupa por nivel. La parcela de un socio se abre en solo lectura, con contacto por llamada o WhatsApp y acceso al expediente técnico. Solo se muestran parcelas de productores que comparten con la cooperativa: al dejar de compartir, el productor deja de aparecer en esta vista, y un lote sin sector no puede ubicarse en el mapa.

**Socios y códigos.** Desde Socios, el gestor ve el cupo de la licencia (plazas ocupadas y libres, y hectáreas contratadas) y el padrón con el estado de cada socio (US08). “Códigos por canjear” abre Códigos, donde se filtran por estado y se agrupan por emisión; cada código ofrece “Copiar” y “Revocar”. “Generar códigos” abre una hoja para definir cantidad, hectáreas por código y vencimiento, y el resultado se muestra en una pantalla con los códigos listos para copiar uno por uno o compartir por WhatsApp. Revocar pide confirmación; si el socio canjeó el código mientras tanto, se informa y se vuelve a Códigos. El padrón solo muestra los datos de membresía autorizados.

Los destinos de gestor se aplican en Kotlin y Flutter según el rol autenticado. La supervisión no concede automáticamente permisos para editar los datos del productor ni para emitir prescripciones manuales. El diseño debe permitir consultar la cartera durante una visita de campo; no presupone que el gestor trabaje siempre en oficina o con conexión estable.

**Recorridos de tarea.**

| Meta | Recorrido principal |
|:-----------------------------|:---------------------------------------------------------------------|
| Dar de alta un lote | Lotes → Registrar lote → delimitación y caracterización → guardar → detalle del lote. |
| Registrar un muestreo | Bitácora → Registrar muestreo → lote y campaña → captura guiada → guardado local → sincronización al recuperar conexión. |
| Consultar y registrar aclareo | Plan → lote y campaña → evaluación y prescripción → Registrar aclareo → confirmación y consulta en Bitácora. |
| Cerrar la campaña | Bitácora → lote y campaña → registro de cosecha → revisión y confirmación del cierre → expediente técnico. |
| Priorizar una visita | Riesgo territorial → ubicación o “¿En qué sector estás?” → sector → Detalle del sector → parcela del socio → motivo y detalle autorizado → expediente técnico. |
| Revisar el acopio | Acopio → campaña → volúmenes verde y negro → cobertura y advertencias. |
| Activar el acceso con código de cooperativa | Suscripción → “Tengo un código de cooperativa” → Canjear código → Compartir con tu cooperativa → “Aceptar y activar” → membresía activa → Inicio. |
| Dejar de compartir con la cooperativa | Cuenta → Suscripción → “Dejar de compartir” → confirmación → aviso de que ya no comparte. |
| Indicar el sector de un lote | Lotes → detalle del lote → “Elegir sector” → sugerencia o lista alfabética → “Guardar sector” → detalle con sector. |
| Administrar socios y códigos | Socios → Códigos por canjear → Generar códigos → cantidad, hectáreas y vencimiento → códigos generados → copiar o compartir. |
| Revocar un código | Socios → Códigos → código “Por canjear” → Revocar → confirmación → plaza liberada. |

Los formularios indican el paso actual y permiten retroceder sin perder los datos ya guardados. La acción Atrás retorna a la pantalla de origen; cuando se abandona una edición sin guardar, se explica la consecuencia. El encabezado identifica lote y campaña en las pantallas que lo requieren. No se exige una hilera permanente de migas de pan en teléfonos: el contexto se conserva mediante títulos y navegación de retorno.

**Conectividad y acceso directo.** La captura de muestreos conserva los registros localmente y diferencia su guardado de la aceptación del servidor. Las pantallas pueden mostrar información previamente almacenada y autorizada con su fecha de actualización, sin garantizar que esté completa o vigente. Los cálculos de carga y prescripción, la actualización del riesgo y acopio, el cierre confirmado, la generación de PDF, las operaciones de suscripción y las operaciones sobre códigos y membresía (canjear, generar, revocar y dejar de compartir) requieren la comunicación correspondiente con el servidor. La asignación del sector de un lote, en cambio, se conserva en el teléfono y se marca “Pendiente de sincronizar” hasta que el servidor la acepte; en Riesgo territorial sin conexión se muestra el último estado guardado con su fecha.

Los enlaces profundos hacia detalles validan sesión, rol y acceso al recurso antes de mostrar datos. Si el recurso no está disponible localmente y no hay conexión, se informa y se permite volver o reintentar. Una prescripción almacenada muestra su fecha y no se presenta como recién calculada. Al retornar de un pago, la aplicación consulta el estado validado por el servidor antes de mostrar la suscripción como activada.
