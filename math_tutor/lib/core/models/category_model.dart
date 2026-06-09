import 'package:flutter/material.dart';

class MathCategory {
  final String id;
  final String name;
  final String description;
  final IconData icon;
  final Color color;
  final List<String> topics;
  final String difficulty;
  final String imageAsset;

  const MathCategory({
    required this.id,
    required this.name,
    required this.description,
    required this.icon,
    required this.color,
    required this.topics,
    required this.difficulty,
    required this.imageAsset,
  });
}

final List<MathCategory> mathCategories = [
  MathCategory(
    id: 'algebra',
    name: 'Algebra',
    description: 'From basic equations to advanced polynomial functions',
    icon: Icons.functions,
    color: const Color(0xFF3B82F6),
    topics: [
      'Linear Equations',
      'Quadratic Equations',
      'Polynomial Functions',
      'Rational Expressions',
      'Exponential & Logarithmic',
      'Complex Numbers',
      'Sequences & Series',
      'Inequalities',
    ],
    difficulty: 'Elementary - High School',
    imageAsset: 'assets/images/algebra.png',
  ),
  MathCategory(
    id: 'geometry',
    name: 'Geometry & Trigonometry',
    description: 'Shapes, angles, proofs, and trigonometric functions',
    icon: Icons.change_history,
    color: const Color(0xFF8B5CF6),
    topics: [
      'Euclidean Geometry',
      'Coordinate Geometry',
      'Trigonometric Functions',
      'Triangle Theorems',
      'Circle Geometry',
      '3D Geometry',
      'Vectors',
      'Transformations',
    ],
    difficulty: 'Middle School - High School',
    imageAsset: 'assets/images/geometry.png',
  ),
  MathCategory(
    id: 'calculus',
    name: 'Calculus',
    description: 'Limits, derivatives, integrals, and differential equations',
    icon: Icons.trending_up,
    color: const Color(0xFFF59E0B),
    topics: [
      'Limits & Continuity',
      'Derivatives',
      'Applications of Derivatives',
      'Integrals',
      'Applications of Integrals',
      'Differential Equations',
      'Multivariable Calculus',
      'Vector Calculus',
    ],
    difficulty: 'High School - University',
    imageAsset: 'assets/images/calculus.png',
  ),
  MathCategory(
    id: 'statistics',
    name: 'Statistics & Probability',
    description: 'Data analysis, distributions, hypothesis testing',
    icon: Icons.bar_chart,
    color: const Color(0xFF10B981),
    topics: [
      'Descriptive Statistics',
      'Probability Theory',
      'Random Variables',
      'Probability Distributions',
      'Hypothesis Testing',
      'Regression Analysis',
      'Bayesian Statistics',
      'Statistical Inference',
    ],
    difficulty: 'High School - University',
    imageAsset: 'assets/images/statistics.png',
  ),
  MathCategory(
    id: 'linear_algebra',
    name: 'Linear Algebra',
    description: 'Matrices, vector spaces, linear transformations',
    icon: Icons.grid_on,
    color: const Color(0xFFEF4444),
    topics: [
      'Systems of Equations',
      'Matrix Operations',
      'Vector Spaces',
      'Linear Transformations',
      'Eigenvalues & Eigenvectors',
      'Orthogonality',
      'Determinants',
      'Matrix Decomposition',
    ],
    difficulty: 'University Level',
    imageAsset: 'assets/images/linear_algebra.png',
  ),
  MathCategory(
    id: 'advanced',
    name: 'Advanced Mathematics',
    description: 'Real analysis, abstract algebra, topology, and more',
    icon: Icons.auto_graph,
    color: const Color(0xFF6366F1),
    topics: [
      'Real Analysis',
      'Abstract Algebra',
      'Topology',
      'Number Theory',
      'Discrete Mathematics',
      'Graph Theory',
      'Combinatorics',
      'Mathematical Logic',
    ],
    difficulty: 'University - Graduate',
    imageAsset: 'assets/images/advanced.png',
  ),
];
