import 'app_function_context.dart';
import 'app_function_parameter.dart';
import 'app_function_return_type.dart';

/// Signature implemented by every Flutter-side app function handler.
///
/// The [parameters] map is the validated, type-coerced view of the
/// `AppFunctionData` payload that the agent sent. The return value must
/// match the [AppFunctionDefinition.returnType] contract.
typedef AppFunctionHandler = Future<dynamic> Function(
  AppFunctionContext context,
  Map<String, dynamic> parameters,
);

/// Declarative description of a single Dart-registered app function.
///
/// The Android bridge exposes a single `@AppFunctionDeclaration` that dispatches by
/// `id` to the Dart handler in [handler]. Individual Dart definitions are
/// not published as Android AppFunctions metadata.
///
/// All fields except [parameters] and [returnType] are required. The
/// [description] and per-parameter [AppFunctionParameter.description]
/// should accurately document behavior, parameters, and constraints for
/// callers that receive the Dart definitions.
class AppFunctionDefinition {
  /// The unique identifier of the function. Must match the ID the agent
  /// uses when calling the function (e.g. `createTask`).
  final String id;

  /// Description of the function for consumers of the Dart definition.
  final String description;

  /// The function's parameter list, in declaration order. May be empty
  /// for parameter-less functions.
  final List<AppFunctionParameter> parameters;

  /// The function's return type. Defaults to [AppFunctionReturnType.void]
  /// for action-style functions.
  final AppFunctionReturnType returnType;

  /// The Dart handler invoked when the function is called.
  final AppFunctionHandler handler;

  const AppFunctionDefinition({
    required this.id,
    required this.description,
    this.parameters = const [],
    this.returnType = AppFunctionReturnType.voidType,
    required this.handler,
  });

  /// Serialises this definition to a JSON-compatible map for the
  /// use by consumers of the Dart definition. This does not publish metadata.
  Map<String, dynamic> toJson() => <String, dynamic>{
        'id': id,
        'description': description,
        'parameters': parameters.map((p) => p.toJson()).toList(),
        'returnType': returnType.toJson(),
      };

  @override
  String toString() =>
      'AppFunctionDefinition(id: $id, parameters: ${parameters.length}, returnType: $returnType)';
}
