# Maximiliano López Rosillo

Estudio Ingeniería de Sistemas de Telecomunicación en La Salle Barcelona. En mis prácticas en Técnicas Reunidas comparé planos de fibra óptica con listados de equipos para dos proyectos industriales en Abu Dabi. Ahora busco prácticas en las que pueda combinar ingeniería, análisis de datos y consultoría tecnológica.

## BowBets

Soy el desarrollador principal de BowBets, una plataforma que compara cuotas deportivas de distintos proveedores. La primera dificultad fue decidir cuándo dos cuotas representan el mismo resultado. Unifiqué los nombres de partidos y mercados en PostgreSQL y tuve que decidir qué fecha mostrar. Si una cuota se capturó hace diez minutos y acaba de entrar en la base de datos, ¿qué antigüedad tiene para quien la consulta?

Uso la hora de captura. Esta decisión se puede probar con dos registros ficticios y una consulta corta. [Ver el ejemplo en SQL](https://github.com/maxilpzz/maxilpzz/blob/main/ejemplos/vigencia-cuotas.sql) · [Conocer el comparador](https://bowbets.com/herramientas/comparador)

Otras tres decisiones de BowBets reflejan el tipo de problemas que me gusta resolver.

- **IA aplicada.** Integré un agente que extrae plazos, límites e importes de las condiciones de una promoción y cita el texto de origen. Si falta un dato necesario, los controles en Python detienen el cálculo.
- **Redes.** Los equipos de recogida de datos se comunican mediante Tailscale. Si un proveedor responde por una ruta pero falla por otra, podemos acotar dónde investigar la incidencia.
- **Conciliación.** El módulo contable calcula en céntimos cuánto debería liquidarse y lo compara con el importe registrado. Si los dos difieren, conserva ambos para que se pueda explicar el descuadre.

## Dos proyectos de La Salle

**Control de acceso por VPN en Azure.** En pareja, configuramos tres perfiles de acceso a una red privada y probamos ping, web y transferencia de ficheros con cada uno. Documentamos las nueve combinaciones con Wireshark. Cada perfil pudo usar el servicio que le correspondía y los otros dos quedaron bloqueados.

**The Citadel System.** En pareja, desarrollamos en C un sistema distribuido sobre Linux. Probamos cómo viajaban mensajes y archivos entre nodos mediante sockets TCP, tanto en una conexión directa como a través de un nodo intermedio. Dentro de cada máquina usamos pipes para coordinar los procesos.
