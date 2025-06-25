import 'package:flutter/material.dart';

/// Widget personalizado que representa un campo de texto con etiqueta,
/// validación y función para guardar el valor.

class TextInput extends StatelessWidget {
  final String label;
  final String? Function(String?)? validator;
  final Function(String?)? onSaved;

  /// Constructor que requiere la etiqueta y acepta opcionalmente validador y onSaved.
  const TextInput({
    required this.label,
    this.validator,
    this.onSaved,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: label, // Etiqueta visible del campo
        border: const OutlineInputBorder(),
      ),
      validator: validator, // Función para validar el input
      onSaved: onSaved, // Función para guardar el input al enviar formulario
    );
  }
}
