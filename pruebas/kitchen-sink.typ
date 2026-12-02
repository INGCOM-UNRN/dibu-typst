// Dibuja todos los bloques del kitchen sink de dibu, para verificar que Typst acepte cada SVG.
//   typst compile --root .. --input dibu=/dibu pruebas/kitchen-sink.typ salida/kitchen-sink.pdf
#import "../paquete/lib.typ": dibu
#let raiz = sys.inputs.at("dibu", default: "/dibu")
#let texto = read(raiz + "/fixtures/kitchen_sink/kitchen_sink.yaml")
// Parte por `- id: ` para pasar el YAML crudo al motor de dibu (soporta tags como !blank).
#let bloques = ("\n" + texto).split("\n- id: ").slice(1).map(s => "- id: " + s)
#set page(width: 21cm, height: auto, margin: 1cm)
#for (i, b) in bloques.enumerate() [
  #text(size: 8pt)[Bloque #(i + 1)]
  #dibu(b, width: 100%, fit: "contain")
  #dibu(b, theme: "dark", width: 40%)
]
#bloques.len() bloques.
