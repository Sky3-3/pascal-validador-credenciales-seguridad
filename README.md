# Pascal: Sistema GUI de Validación de Credenciales y Auditoría de Complejidad de Contraseñas

Este repositorio contiene un módulo práctico de seguridad informática desarrollado en **Pascal** utilizando el entorno **Lazarus / Delphi**. La aplicación implementa una interfaz gráfica de usuario (GUI) básica para simular un control de acceso de inicio de sesión, procesando hilos de caracteres de forma atómica para validar su estructura frente a múltiples reglas de negocio y políticas corporativas de complejidad de contraseñas concurrentes.

---

## 📊 Interfaz Gráfica del Módulo

Para documentar tu interfaz y la disposición de las entradas de texto del login, guarda la captura de pantalla de tu formulario en la raíz del repositorio con el nombre exacto de `interfaz_seguridad.png`:

![Interfaz del Validador de Contraseñas](interfaz_seguridad.png)

---

## ⚙️ Arquitectura del Motor de Auditoría Lógica

El código fuente en `src/Unit1.pas` evalúa la fortaleza de las credenciales utilizando un esquema iterativo de control de subrangos ASCII:

### 1. Desglose y Clasificación de Caracteres (`String Parsing`)
El procedimiento extrae el stream del cuadro `edt_contrasena` y ejecuta un recorrido indexado estricto carácter por carácter. Utilizando operadores relacionales sobre constantes de tipo char, clasifica y acumula de forma paralela las frecuencias de mayúsculas, minúsculas y dígitos numéricos:
```pascal
for i := 1 to 8 do
begin
  if (carac[i] >= 'A') and (carac[i] <= 'Z') then cant_mayus := cant_mayus + 1;
  if (carac[i] >= 'a') and (carac[i] <= 'z') then cant_minus := cant_minus + 1;
  if (carac[i] >= '0') and (carac[i] <= '9') then cant_digit := cant_digit + 1;
end;
```
### 2. Version V2 - Para validador de contraseñas
```pascal
var
  Form1: TForm1;
  carac, mayus: string;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.btn_verificarClick(Sender: TObject);
begin
     carac:=edt_contrasena.Text;
     mayus:=LowerCase(carac);

     if ((length(carac)>=6) and (length(carac)<=8)) and ((pos(#64, carac)>0) or (pos(#35, carac)>0) or (pos(#37, carac)>0)) and (carac[1]<mayus[1]) then
        showmessage('la contraseña es valida')
     else
        showmessage('vuelve a verificar tu contraseña');

end;   

```

### 2. Máquina de Evaluación de Políticas Concurrentes

El motor evalúa de forma simultánea el cumplimiento de dos directivas lógicas independientes para determinar el nivel de seguridad:

* **Política Estándar (Versión 1):** Valida que la composición total de la cadena esté conformada únicamente por la combinación exacta de minúsculas y dígitos numéricos (`cant_minus + cant_digit = 8`).
* **Política Restringida (Versión 2):** Exige un nivel mínimo de fortaleza requiriendo la presencia obligatoria de al menos 3 mayúsculas y exactamente 1 carácter numérico (`(cant_mayus >= 3) and (cant_digit = 1)`).

---

## 🛠️ Conceptos Técnicos Aplicados

* **Análisis de Subrangos Alfanuméricos**: Uso de condicionales relacionales en Pascal para evaluar códigos posicionales ASCII de caracteres individuales sin necesidad de importar librerías de expresiones regulares externas.
* **Control de Excepciones por Delimitación de Longitud**: Implementación de guardas estructurales basadas en la función nativa `length()` para neutralizar fallos de desbordamiento de índices en arreglos de memoria en tiempo de ejecución.
* **Banderas booleanas de Estado Binario**: Uso de variables del tipo `boolean` (`cumple1` y `cumple2`) encargadas de aislar el procesamiento del cómputo algorítmico de la lógica de salida visual en los componentes de interfaz.

