import 'dart:convert';
import 'package:flutter/foundation.dart';

/// JSON validation utility
/// Implements Core Rule #3: Structured Outputs - All AI responses must be valid JSON
class JsonValidator {
  /// Validate that a string is valid JSON
  /// Returns the parsed JSON object if valid, null otherwise
  static dynamic validateJson(String jsonString) {
    try {
      return jsonDecode(jsonString);
    } catch (e) {
      debugPrint('Invalid JSON: $e');
      debugPrint('JSON string: ${jsonString.substring(0, jsonString.length > 100 ? 100 : jsonString.length)}...');
      return null;
    }
  }

  /// Validate JSON and return a safe default if invalid
  /// Prevents app crashes from malformed AI responses
  static Map<String, dynamic> validateJsonWithDefault(
    String jsonString, {
    Map<String, dynamic>? defaultResponse,
  }) {
    final parsed = validateJson(jsonString);
    
    if (parsed is Map<String, dynamic>) {
      return parsed;
    }
    
    return defaultResponse ?? {
      'error': 'Invalid JSON response',
      'message': 'The AI returned an invalid response format',
    };
  }

  /// Validate that JSON contains required fields
  static bool validateJsonStructure(
    Map<String, dynamic> json,
    List<String> requiredFields,
  ) {
    for (final field in requiredFields) {
      if (!json.containsKey(field)) {
        debugPrint('Missing required field: $field');
        return false;
      }
    }
    return true;
  }

  /// Safely parse AI response with error handling
  /// Returns a safe response object that won't crash the app
  static Map<String, dynamic> parseAIResponse(String aiResponse) {
    // Try to extract JSON from markdown code blocks if present
    String cleanedResponse = aiResponse.trim();
    
    // Remove markdown code blocks if present
    if (cleanedResponse.startsWith('```json')) {
      cleanedResponse = cleanedResponse
          .replaceFirst('```json', '')
          .replaceFirst('```', '')
          .trim();
    } else if (cleanedResponse.startsWith('```')) {
      cleanedResponse = cleanedResponse
          .replaceFirst('```', '')
          .replaceFirst('```', '')
          .trim();
    }

    // Validate and parse
    final parsed = validateJson(cleanedResponse);
    
    if (parsed is Map<String, dynamic>) {
      return parsed;
    }
    
    // Return safe default if parsing fails
    return {
      'error': 'Failed to parse AI response',
      'raw_response': aiResponse.substring(0, aiResponse.length > 200 ? 200 : aiResponse.length),
    };
  }

  /// Check if a string is likely JSON (quick check)
  static bool looksLikeJson(String str) {
    final trimmed = str.trim();
    return (trimmed.startsWith('{') && trimmed.endsWith('}')) ||
           (trimmed.startsWith('[') && trimmed.endsWith(']'));
  }
}

