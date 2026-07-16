# Mini Lokal

Aplicación Rails pequeña que implementa el flujo de referencia para la entrevista técnica de Lokal. Una tienda agrega productos de distintos makers a un carrito, crea una orden y obtiene una suborden por cada maker involucrado.

La consigna original está en [`technical-interview-take-home.md`](technical-interview-take-home.md).

## Requisitos

- Ruby 3.4.1
- Rails 8.1.3
- SQLite 3
- Tailwind CSS 4

## Instalación

```bash
bundle install
bin/rails db:prepare
bin/rails db:seed
```

## Ejecución

```bash
bin/dev
```

La aplicación queda disponible en `http://localhost:3000`.

También puedes ejecutar `bin/rails server`; Puma iniciará el watcher de Tailwind en desarrollo.

Para compilar los estilos manualmente:

```bash
bin/rails tailwindcss:build
```

## Tests

```bash
bundle exec rspec
```

## Modelo de datos

```text
Shop
└── Order
    └── SubOrder ── Maker
        └── OrderItem ── Product ── Maker
```

- `Shop`: tienda que realiza la compra.
- `Maker`: proveedor de productos.
- `Product`: producto con precio actual, stock informativo y maker.
- `Order`: compra completa realizada por una tienda.
- `SubOrder`: agrupación de los productos de un maker dentro de una orden.
- `OrderItem`: snapshot de producto, cantidad y precio unitario al crear la orden.

El carrito no se persiste en la base de datos. `Cart` y `CartItem` son valores respaldados por la sesión del navegador.

## Decisiones principales

- Los montos se guardan como enteros en centavos para evitar errores de punto flotante.
- El backend obtiene los precios actuales de los productos; no confía en montos enviados por la interfaz.
- `OrderItem#unit_price_cents` conserva el precio histórico de la compra.
- La orden, sus subórdenes y sus ítems se crean dentro de una transacción.
- Los totales se derivan de los ítems y no se duplican en columnas adicionales.
- La creación de una orden valida y descuenta el stock disponible.
- La autenticación, los pagos y los envíos están fuera del alcance de esta base.

## Interfaz

La interfaz utiliza Tailwind CSS mediante `tailwindcss-rails`. Las vistas contienen las utilities y `app/assets/tailwind/application.css` declara únicamente los tokens de color y tipografía de Lokal.

## Design system

Las instrucciones visuales de Lokal están disponibles para ambos agentes:

- `.agents/skills/lokal-design-system/SKILL.md`
- `.claude/skills/lokal-design-system/SKILL.md`

La referencia visual canónica está en `output/component-brand-manual.html`.
