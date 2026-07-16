# Entrevista tecnica: mini marketplace B2B

## Objetivo

Construir una aplicacion web pequeña que permita completar un flujo de compra en un marketplace con multiples proveedores.

El objetivo de esta tarea no es medir cuantas funcionalidades puedes desarrollar ni producir una aplicacion lista para producción. Queremos entender como analizas un problema, tomas decisiones, utilizas herramientas de desarrollo y explicas tu solucion.

## Tiempo esperado

- Tendras el plazo calendario indicado en el correo para realizar la entrega.
- Esperamos que dediques un maximo de 6 horas efectivas a la implementacion.
- No es necesario completar todo si alcanzas el limite de tiempo.
- Si algo queda pendiente, documenta que falta, como lo resolverias y por que priorizaste otras partes.

Respetar el limite de tiempo y priorizar correctamente forma parte del ejercicio.

## Uso de inteligencia artificial

Puedes utilizar libremente Codex, Claude Code, ChatGPT, documentación, buscadores y cualquier otra herramienta que uses normalmente para desarrollar.

Debes comprender y poder explicar todo el código entregado.

En el README incluye brevemente:

- Que herramientas utilizaste.
- Para qué las utilizaste.
- Qué propuestas generadas por IA modificaste, descartaste o tuviste que verificar.

No evaluaremos negativamente el uso de IA. Evaluaremos el criterio con el que la utilizas y verificas sus resultados.

## Tecnología

La aplicacion debe utilizar Ruby on Rails para el backend.

Para la interfaz puedes utilizar la alternativa que prefieras, por ejemplo:

- Vue.
- Hotwire.
- Vistas tradicionales de Rails.
- Otro framework frontend que puedas integrar razonablemente con Rails.

Puedes utilizar PostgreSQL o SQLite. No es necesario desplegar la aplicacion en internet.

## Contexto

Una tienda puede comprar productos publicados por diferentes proveedores.

Al confirmar una compra, se genera una orden que contiene todos los productos seleccionados. Como una misma orden puede incluir productos de varios proveedores, sus productos deben agruparse en subordenes: una suborden por cada proveedor involucrado.

La aplicacion debe permitir completar el flujo desde la seleccion de productos hasta la consulta de la orden creada, incluyendo sus respectivas subordenes.

## Flujo requerido

La persona usuaria debe poder:

1. Ver un catalogo de productos disponibles.
2. Agregar productos y cantidades a un carrito.
3. Modificar o eliminar productos del carrito.
4. Ver el contenido del carrito agrupado por proveedor.
5. Ver los subtotales por proveedor y el total general.
6. Confirmar la compra.
7. Consultar la orden creada, sus subordenes y sus productos.

La interfaz debe ser funcional y comprensible. No esperamos un trabajo avanzado de diseno visual.

## Reglas de negocio

- Cada producto pertenece a un unico proveedor.
- Cada producto tiene nombre y precio.
- Una tienda realiza una orden que puede contener uno o más productos.
- Las cantidades deben ser números enteros mayores que cero.
- Al confirmar la compra se debe crear una suborden por cada proveedor incluido.
- Cada item debe conservar el precio utilizado al momento de la compra, aunque posteriormente cambie el precio del producto.
- Cada suborden debe exponer su subtotal.
- La orden debe exponer su total general.
- La creacion de la orden debe ser consistente: ante un error no deben quedar ordenes o subordenes creadas parcialmente.
- Cuando una operacion no pueda completarse, la interfaz debe mostrar un mensaje comprensible.

## Datos iniciales

Incluye seeds o un mecanismo equivalente que permita probar la aplicacion rapidamente con, al menos:

- Una tienda.
- Dos proveedores.
- Tres productos por proveedor.
- Productos con diferentes precios y niveles de stock.

No es necesario construir interfaces para administrar estos registros.  
Puedes poblar los datos a mano. No es necesario usar un seed.rb si no quieres. Lo relevante es que al momento de presentar existan datos para hacer pruebas.

## Decisiones abiertas

Puedes decidir libremente:

- El modelo de datos y las asociaciones.
- Como representar y calcular los montos.
- Como organizar la logica de creacion de la orden.
- Como gestionar el estado del carrito.
- El formato de las respuestas del backend.
- La estructura y apariencia de la interfaz.
- Que casos adicionales consideras importante cubrir.

Documenta los supuestos relevantes y los principales tradeoffs de tu solucion. No agregues complejidad pensando en requisitos futuros que no aparecen en esta consigna.

## Fuera de alcance

No necesitas implementar:

- **Registro, autenticacion** o recuperación de contraseña.
- Roles o permisos.
- Pagos reales.
- Calculo de impuestos o envíos.
- Integraciones externas.
- Carga de imágenes.
- Panel de administración.
- Emails o notificaciones.
- Diseño visual sofisticado.
- Despliegue en producción.

Puedes simular una tienda autenticada o utilizar siempre la tienda creada en los datos iniciales.

## Calidad esperada

Esperamos encontrar:

- Código legible y organizado.
- Validaciones para las reglas centrales.
- Manejo razonable de errores.
- Tests automatizados para los comportamientos que consideres mas importantes.
- Instrucciones claras para ejecutar la aplicacion y sus tests.
- Commits que permitan comprender la evolucion de la solucion.

No se espera cobertura completa ni una arquitectura preparada para gran escala.

## Entrega

Entrega un repositorio Git con:

- El código fuente.
- Las migraciones necesarias.
- Los datos iniciales.
- Los tests automatizados.
- Un README con instrucciones de instalación y ejecución.

El README tambien debe responder brevemente:

1. Qué decisiones de diseño consideras más importantes.
2. Qué supuestos realizaste.
3. Qué casos borde cubriste y cuales dejaste fuera.
4. Qué cambiarias si la aplicación tuviera que operar en producción.
5. Qué implementarias a continuación si tuvieras mas tiempo.
6. Cómo utilizaste herramientas de inteligencia artificial.



## Entrevista posterior

En una entrevista de aproximadamente 60 minutos:

- Nos mostraras el flujo funcionando.
- Explicaras la estructura y las decisiones principales.
- Revisaremos juntos una parte del codigo y los tests.
- Conversaremos sobre limitaciones y alternativas.
- Te pediremos incorporar un cambio pequeno de requerimiento utilizando las herramientas que prefieras, incluida IA.

No es necesario preparar una presentacion. La conversacion se realizara directamente sobre la aplicacion y el codigo.

## Criterios de evaluacion

Evaluaremos principalmente:

- Comprensión y descomposición del problema.
- Claridad de las decisiones y sus tradeoffs.
- Correctitud de las reglas centrales.
- Capacidad para identificar casos borde.
- Estrategia de tests y verificación.
- Organización del código.
- Manejo de errores y consistencia de los datos.
- Capacidad para explicar y modificar la solución.
- Uso critico de herramientas de inteligencia artificial.
- Comunicación durante la entrevista.

No evaluaremos la solución por cantidad de código, cantidad de funcionalidades adicionales o nivel de sofisticacion visual.

## Checklist antes de entregar

- [ ] La aplicación puede ejecutarse siguiendo el README.
- [ ] Existen datos iniciales suficientes para probar el flujo.
- [ ] Se puede crear una orden con productos de varios proveedores.
- [ ] La orden genera una suborden por proveedor.
- [ ] Los totales se muestran correctamente.
- [ ] Los tests pueden ejecutarse siguiendo el README.
- [ ] Los supuestos, pendientes y uso de IA están documentados.