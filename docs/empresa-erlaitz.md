# ERLAITZ Componentes S.L.
### Dosier de empresa · Proyecto de Digitalización, 2ª evaluación (TS Automatización y Robótica Industrial)

> Empresa ficticia creada con fines educativos. *Erlaitz* significa «cornisa» en euskera.

## 1. Quiénes somos
ERLAITZ es una **planta robotizada de componentes metálicos para automoción** situada en Bizkaia. Suelda, mecaniza, ensambla, inspecciona y paletiza piezas para fabricantes de vehículos y proveedores Tier 1.

| Dato | Valor |
|---|---|
| Plantilla | 85 personas (16 operadores de célula, 3 técnicos de mantenimiento, 1 técnica de automatización en esta línea) |
| Turnos | Mañana, tarde y noche (la noche solo en las células C-SOLD-01, C-SOLD-02, C-MEC-01 y C-PAL-01) |
| Certificaciones | IATF 16949 (calidad en automoción) |
| Clientes | 4 (en `datos/clientes.csv`) |

## 2. La línea robotizada
| Código | Célula | Robot / equipamiento | Año |
|---|---|---|---|
| C-SOLD-01 | Soldadura MIG robotizada | 2 robots de 6 ejes + posicionador | 2018 |
| C-SOLD-02 | Soldadura por puntos | Robot de 6 ejes (carga 210 kg) con pinza servo | 2015 |
| C-ENS-01 | Ensamblaje colaborativo | Cobot de 6 ejes + atornillador | 2023 |
| C-MEC-01 | Mecanizado con carga robotizada | Robot de 6 ejes + centro de mecanizado | 2020 |
| C-VIS-01 | Inspección por visión artificial | Robot SCARA + 2 cámaras | 2022 |
| C-PAL-01 | Paletizado de final de línea | Robot de paletizado de 4 ejes | 2017 |

## 3. El problema
El nuevo responsable de ingeniería, **Unai Bengoetxea**, se encuentra esto:
1. **Los datos están en islas.** Cada célula tiene su HMI y el SCADA guarda las alarmas, pero nadie las analiza. La producción por turno se apunta en Excel.
2. **Los comentarios de las alarmas son texto libre** («el robot se para en el giro», «barrera cortada al retirar palet»…). Imposible de analizar a mano.
3. **Hubo una avería grave**: el **16/06/2026, el robot de C-SOLD-02 se quedó bloqueado** (reductor del eje 2). Costó 9 850 € de reparación y casi un día sin la célula. Unai sospecha que hubo síntomas antes.
4. **El cliente Südring se queja** de que sus brazos de suspensión llegan tarde, y la célula de visión rechazó muchas piezas en primavera «que parecían buenas».
5. **La ciberseguridad es nula**: la red de planta está mezclada con la de oficinas, los HMI usan la contraseña de fábrica y los programas de los robots se copian con un USB.

**El encargo:** desarrollar la plataforma web **ERLAITZ Células 4.0** para analizar los datos de la línea, usar IA sobre las alarmas y hacerlo todo de forma segura.

## 4. Roles de la plataforma
| Rol | Persona tipo | Qué puede hacer |
|---|---|---|
| **Ingeniería** (admin) | Unai Bengoetxea / Laura Ezkurra (AU-01) | Todo: paneles, costes, cambios de programa, usuarios, registro de auditoría |
| **Mantenimiento** | Xabier Lekue (MT-01) | Producción y alarmas de todas las células; registra mantenimientos |
| **Operador** | Hugo Pérez (OP-02, C-SOLD-02) | Registra su producción de turno y sus alarmas; ve **solo lo suyo** |
| **Cliente** | Compras de Südring Fahrwerk | Ve **solo sus pedidos** y su estado. Nunca costes, alarmas ni personas |

## 5. Los datos (enero – noviembre de 2026)
| Fichero | Contenido | Filas |
|---|---|---|
| `celulas.csv` | Las 6 células | 6 |
| `clientes.csv` | Clientes | 4 |
| `productos.csv` | Referencias: célula, tiempo de ciclo objetivo, precio y coste | 12 |
| `operarios.csv` | Operadores y técnicos | 20 |
| `ordenes_produccion.csv` | Órdenes de producción (OP) | ≈ 430 |
| `produccion_turnos.csv` | Un registro por célula y turno: paros, ciclos, OK/NOK, tiempo de ciclo medio y energía | ≈ 3 000 |
| `alarmas.csv` | Registro de alarmas del SCADA: código, texto, categoría, severidad, duración y **comentario del operador** | ≈ 5 200 |
| `mantenimientos.csv` | Preventivos y correctivos | ≈ 65 |
| `cambios_programa.csv` | Cambios de programa en robots, PLC y visión | 7 |

## 6. Preguntas de negocio
1. ¿Cuál es el **OEE** de cada célula? ¿Qué le falla a la peor: disponibilidad, rendimiento o calidad?
2. ¿Qué alarmas **paran más la línea**? ¿Coincide la más frecuente con la que más tiempo nos hace perder?
3. ¿Había **síntomas** antes de la avería de C-SOLD-02? ¿Cuándo se podría haber detectado?
4. ¿Qué pasó con la **célula de visión** en primavera? ¿Tiene relación con algún cambio de programa?
5. ¿Hay diferencias **entre turnos**? ¿Por qué causas?
6. ¿Sirvió de algo el **último cambio de programa del cobot**?
7. ¿Cuánta **energía por pieza** consume cada célula? ¿Hay consumo cuando la célula está parada?
8. ¿Cuál es el **MTBF y el MTTR** de cada célula?

## 7. Normas sobre los datos
- Los datos son ficticios, pero se tratan **como si fueran reales**: hay datos personales de trabajadores y datos comerciales de clientes.
- No modifiques los CSV originales.
- Envía a la IA solo los datos necesarios, preferiblemente agregados o con códigos en lugar de nombres.
