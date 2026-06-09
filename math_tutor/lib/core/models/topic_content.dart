class TopicContent {
  final String id;
  final String title;
  final String description;
  final String concept;
  final List<String> keyPoints;
  final String formula;
  final List<Example> examples;
  final List<String> practiceProblems;
  final String difficulty;

  TopicContent({
    required this.id,
    required this.title,
    required this.description,
    required this.concept,
    required this.keyPoints,
    required this.formula,
    required this.examples,
    required this.practiceProblems,
    required this.difficulty,
  });
}

class Example {
  final String problem;
  final String solution;
  final String explanation;

  Example({
    required this.problem,
    required this.solution,
    required this.explanation,
  });
}

// Complete topic database for ALL 6 categories
final Map<String, Map<String, TopicContent>> topicDatabase = {
  // ========== ALGEBRA (already exists) ==========
  'algebra': {
    'Linear Equations': TopicContent(
      id: 'linear_equations',
      title: 'Linear Equations',
      description: 'Equations where the highest power of the variable is 1',
      concept:
          'A linear equation in one variable has the form ax + b = c, where a, b, and c are constants and a ≠ 0.',
      keyPoints: [
        'Isolate the variable on one side',
        'Perform same operation on both sides',
        'Check your solution by substitution',
      ],
      formula: 'ax + b = c → x = (c - b) / a',
      examples: [
        Example(
          problem: 'Solve: 3x + 7 = 22',
          solution: 'x = 5',
          explanation:
              'Subtract 7 from both sides: 3x = 15. Then divide by 3: x = 5.',
        ),
      ],
      practiceProblems: ['2x + 5 = 13', '4x - 3 = 17', 'x/2 + 6 = 10'],
      difficulty: 'Beginner',
    ),
    'Quadratic Equations': TopicContent(
      id: 'quadratic_equations',
      title: 'Quadratic Equations',
      description: 'Equations of degree 2 in the form ax² + bx + c = 0',
      concept:
          'Quadratic equations can be solved by factoring, completing the square, or using the quadratic formula.',
      keyPoints: [
        'Use quadratic formula: x = (-b ± √(b²-4ac)) / 2a',
        'Discriminant determines nature of roots',
        'Can factor if discriminant is perfect square',
      ],
      formula: 'x = (-b ± √(b²-4ac)) / 2a',
      examples: [
        Example(
          problem: 'Solve: x² - 5x + 6 = 0',
          solution: 'x = 2 or x = 3',
          explanation: 'Factor: (x-2)(x-3) = 0, so x = 2 or x = 3.',
        ),
      ],
      practiceProblems: ['x² + 4x + 4 = 0', '2x² - 7x + 3 = 0'],
      difficulty: 'Intermediate',
    ),
    'Polynomial Functions': TopicContent(
      id: 'polynomial_functions',
      title: 'Polynomial Functions',
      description: 'Functions involving non-negative integer powers of x',
      concept:
          'A polynomial function has the form f(x) = aₙxⁿ + aₙ₋₁xⁿ⁻¹ + ... + a₁x + a₀.',
      keyPoints: [
        'Degree is highest power of x',
        'Leading coefficient determines end behavior',
        'Factor theorem: if f(a)=0, then (x-a) is a factor',
      ],
      formula: 'f(x) = aₙxⁿ + ... + a₀',
      examples: [
        Example(
          problem: 'Find degree of f(x) = 3x⁴ - 2x² + 7',
          solution: 'Degree = 4',
          explanation: 'The highest power of x is 4.',
        ),
      ],
      practiceProblems: ['Factor x³ - 8', 'Find roots of x³ - 6x² + 11x - 6'],
      difficulty: 'Intermediate',
    ),
    'Rational Expressions': TopicContent(
      id: 'rational_expressions',
      title: 'Rational Expressions',
      description: 'Fractions with polynomial numerator and denominator',
      concept:
          'A rational expression is a ratio of two polynomials: P(x)/Q(x) where Q(x) ≠ 0.',
      keyPoints: [
        'Simplify by factoring and canceling',
        'Find common denominators for addition',
        'Watch for excluded values',
      ],
      formula: 'P(x)/Q(x), Q(x) ≠ 0',
      examples: [
        Example(
          problem: 'Simplify: (x²-4)/(x-2)',
          solution: 'x + 2 (x ≠ 2)',
          explanation: 'Factor numerator: (x+2)(x-2)/(x-2) = x+2, but x≠2.',
        ),
      ],
      practiceProblems: ['1/x + 1/(x+1)', '(x²-9)/(x+3)'],
      difficulty: 'Intermediate',
    ),
    'Exponential & Logarithmic': TopicContent(
      id: 'exponential_logarithmic',
      title: 'Exponential & Logarithmic',
      description: 'Functions with variable in exponent or logarithm',
      concept:
          'Exponential functions grow/decay by constant ratio. Logarithms are inverse of exponentials.',
      keyPoints: [
        'a^x = b → x = logₐ(b)',
        'ln(e^x) = x and e^(ln x) = x',
        'Exponential growth: y = a·b^x',
      ],
      formula: 'logₐ(x) = ln(x)/ln(a), a^x = e^(x·ln a)',
      examples: [
        Example(
          problem: 'Solve: 2^x = 32',
          solution: 'x = 5',
          explanation: '32 = 2^5, so x = 5.',
        ),
      ],
      practiceProblems: ['3^x = 81', 'log₂(x) = 5', 'e^(2x) = 10'],
      difficulty: 'Advanced',
    ),
    'Complex Numbers': TopicContent(
      id: 'complex_numbers',
      title: 'Complex Numbers',
      description: 'Numbers of the form a + bi where i = √-1',
      concept:
          'Complex numbers extend real numbers with imaginary unit i where i² = -1.',
      keyPoints: [
        'i² = -1, i³ = -i, i⁴ = 1',
        'Add: (a+bi) + (c+di) = (a+c) + (b+d)i',
        'Multiply using FOIL and replace i² with -1',
      ],
      formula: 'z = a + bi, |z| = √(a² + b²)',
      examples: [
        Example(
          problem: 'Simplify: (3 + 2i)(1 - i)',
          solution: '5 - i',
          explanation: 'FOIL: 3 - 3i + 2i - 2i² = 3 - i + 2 = 5 - i.',
        ),
      ],
      practiceProblems: ['(2+i) + (3-2i)', 'i^15', 'Solve x² + 4 = 0'],
      difficulty: 'Advanced',
    ),
    'Sequences & Series': TopicContent(
      id: 'sequences_series',
      title: 'Sequences & Series',
      description: 'Ordered lists of numbers and their sums',
      concept:
          'Arithmetic sequences have common difference; geometric have common ratio.',
      keyPoints: [
        'Arithmetic: aₙ = a₁ + (n-1)d',
        'Geometric: aₙ = a₁·r^(n-1)',
        'Sum formulas for finite and infinite series',
      ],
      formula: 'Sₙ = n/2(2a₁ + (n-1)d) or Sₙ = a₁(1-rⁿ)/(1-r)',
      examples: [
        Example(
          problem: 'Find 10th term of 2, 5, 8, 11...',
          solution: 'a₁₀ = 29',
          explanation: 'a₁=2, d=3, so a₁₀ = 2 + 9(3) = 29.',
        ),
      ],
      practiceProblems: ['Sum of 1+3+5+...+19', 'Find 5th term of 3, 6, 12...'],
      difficulty: 'Intermediate',
    ),
    'Inequalities': TopicContent(
      id: 'inequalities',
      title: 'Inequalities',
      description: 'Mathematical statements using <, >, ≤, ≥',
      concept:
          'Inequalities show relationships where one expression is greater or less than another.',
      keyPoints: [
        'Flip sign when multiplying/dividing by negative',
        'Compound inequalities: a < x < b',
        'Absolute value: |x| < a means -a < x < a',
      ],
      formula: '|x - a| < b → a-b < x < a+b',
      examples: [
        Example(
          problem: 'Solve: 2x - 3 > 7',
          solution: 'x > 5',
          explanation: 'Add 3: 2x > 10. Divide by 2: x > 5.',
        ),
      ],
      practiceProblems: ['-3x + 2 ≤ 11', '|2x - 1| < 5', 'x² - 4 > 0'],
      difficulty: 'Beginner',
    ),
  },

  // ========== GEOMETRY (already exists) ==========
  'geometry': {
    'Euclidean Geometry': TopicContent(
      id: 'euclidean_geometry',
      title: 'Euclidean Geometry',
      description: 'Classical geometry based on axioms and theorems',
      concept:
          'Euclidean geometry studies points, lines, planes, and solids in flat space.',
      keyPoints: [
        'Parallel lines never intersect',
        'Triangle sum of angles = 180°',
        'Pythagorean theorem for right triangles',
      ],
      formula: 'a² + b² = c²',
      examples: [
        Example(
          problem: 'Find hypotenuse of right triangle with legs 3 and 4',
          solution: 'c = 5',
          explanation: '3² + 4² = 9 + 16 = 25 = 5².',
        ),
      ],
      practiceProblems: [
        'Find missing side: 5, 12, ?',
        'Angle sum in pentagon'
      ],
      difficulty: 'Beginner',
    ),
    'Coordinate Geometry': TopicContent(
      id: 'coordinate_geometry',
      title: 'Coordinate Geometry',
      description: 'Geometry using coordinate system and algebra',
      concept:
          'Combines algebra and geometry using x-y coordinates to represent points.',
      keyPoints: [
        'Distance: d = √((x₂-x₁)² + (y₂-y₁)²)',
        'Midpoint: M = ((x₁+x₂)/2, (y₁+y₂)/2)',
        'Slope: m = (y₂-y₁)/(x₂-x₁)',
      ],
      formula: 'd = √((x₂-x₁)² + (y₂-y₁)²)',
      examples: [
        Example(
          problem: 'Distance between (1,2) and (4,6)',
          solution: '5',
          explanation: 'd = √((4-1)² + (6-2)²) = √(9+16) = 5.',
        ),
      ],
      practiceProblems: [
        'Midpoint of (2,3) and (6,9)',
        'Slope of line through (1,1) and (3,5)'
      ],
      difficulty: 'Beginner',
    ),
    'Trigonometric Functions': TopicContent(
      id: 'trigonometric_functions',
      title: 'Trigonometric Functions',
      description: 'sin, cos, tan and their relationships',
      concept:
          'Trigonometric functions relate angles to ratios of sides in right triangles.',
      keyPoints: [
        'sin θ = opposite/hypotenuse',
        'cos θ = adjacent/hypotenuse',
        'tan θ = opposite/adjacent = sin/cos',
      ],
      formula: 'sin²θ + cos²θ = 1, tan θ = sin θ / cos θ',
      examples: [
        Example(
          problem: 'Find sin(30°)',
          solution: '1/2',
          explanation:
              'In 30-60-90 triangle, opposite side is half the hypotenuse.',
        ),
      ],
      practiceProblems: ['cos(60°)', 'tan(45°)', 'sin²(45°) + cos²(45°)'],
      difficulty: 'Intermediate',
    ),
    'Triangle Theorems': TopicContent(
      id: 'triangle_theorems',
      title: 'Triangle Theorems',
      description: 'Important theorems about triangles',
      concept:
          'Key theorems include Pythagorean, Law of Sines, and Law of Cosines.',
      keyPoints: [
        'Law of Sines: a/sinA = b/sinB = c/sinC',
        'Law of Cosines: c² = a² + b² - 2ab·cosC',
        'Area = ½ab·sinC',
      ],
      formula: 'c² = a² + b² - 2ab·cosC',
      examples: [
        Example(
          problem: 'Find side c if a=5, b=7, C=60°',
          solution: 'c = √39 ≈ 6.24',
          explanation: 'c² = 25 + 49 - 70(0.5) = 39.',
        ),
      ],
      practiceProblems: [
        'Find angle A if a=8, b=6, B=45°',
        'Area of triangle with sides 5,7,60°'
      ],
      difficulty: 'Intermediate',
    ),
    'Circle Geometry': TopicContent(
      id: 'circle_geometry',
      title: 'Circle Geometry',
      description: 'Properties and theorems about circles',
      concept:
          'Circle geometry involves radius, diameter, chords, arcs, and angles.',
      keyPoints: [
        'Circumference = 2πr',
        'Area = πr²',
        'Inscribed angle = ½ central angle',
      ],
      formula: 'Arc length = rθ, Sector area = ½r²θ (θ in radians)',
      examples: [
        Example(
          problem: 'Find area of circle with radius 5',
          solution: '25π ≈ 78.54',
          explanation: 'A = π(5)² = 25π.',
        ),
      ],
      practiceProblems: [
        'Arc length for r=4, θ=π/3',
        'Find radius if circumference = 31.4'
      ],
      difficulty: 'Intermediate',
    ),
    '3D Geometry': TopicContent(
      id: '3d_geometry',
      title: '3D Geometry',
      description: 'Geometry of three-dimensional shapes',
      concept:
          '3D geometry studies volumes, surface areas of prisms, pyramids, cylinders, cones, spheres.',
      keyPoints: [
        'Volume of sphere = 4/3 πr³',
        'Surface area of cube = 6a²',
        'Volume of cylinder = πr²h',
      ],
      formula: 'V_sphere = 4/3 πr³, SA_cube = 6a²',
      examples: [
        Example(
          problem: 'Volume of sphere with radius 3',
          solution: '36π ≈ 113.1',
          explanation: 'V = 4/3 π(3)³ = 4/3 π(27) = 36π.',
        ),
      ],
      practiceProblems: [
        'Surface area of rectangular prism 2×3×4',
        'Volume of cone r=3, h=4'
      ],
      difficulty: 'Intermediate',
    ),
    'Vectors': TopicContent(
      id: 'vectors',
      title: 'Vectors',
      description: 'Quantities with magnitude and direction',
      concept:
          'Vectors represent directed line segments with both magnitude and direction.',
      keyPoints: [
        'Addition: parallelogram or triangle method',
        'Dot product: a·b = |a||b|cosθ',
        'Cross product gives perpendicular vector',
      ],
      formula: '|v| = √(x² + y² + z²), a·b = a₁b₁ + a₂b₂ + a₃b₃',
      examples: [
        Example(
          problem: 'Find magnitude of v = (3, 4)',
          solution: '5',
          explanation: '|v| = √(9+16) = √25 = 5.',
        ),
      ],
      practiceProblems: [
        'Dot product of (1,2) and (3,4)',
        'Vector from A(1,1) to B(4,5)'
      ],
      difficulty: 'Advanced',
    ),
    'Transformations': TopicContent(
      id: 'transformations',
      title: 'Transformations',
      description:
          'Geometric transformations: translation, rotation, reflection, dilation',
      concept:
          'Transformations change position, size, or orientation of geometric figures.',
      keyPoints: [
        'Translation: shift by (a,b)',
        'Rotation: turn around point by angle',
        'Reflection: mirror over line',
      ],
      formula: 'Rotation: (x,y) → (x·cosθ - y·sinθ, x·sinθ + y·cosθ)',
      examples: [
        Example(
          problem: 'Reflect (3,4) over x-axis',
          solution: '(3, -4)',
          explanation: 'Reflection over x-axis changes y sign.',
        ),
      ],
      practiceProblems: ['Rotate (1,0) by 90°', 'Translate (2,3) by (-1,4)'],
      difficulty: 'Intermediate',
    ),
  },

  // ========== CALCULUS (NEW) ==========
  'calculus': {
    'Limits & Continuity': TopicContent(
      id: 'limits_continuity',
      title: 'Limits & Continuity',
      description:
          'Understanding behavior of functions as they approach specific points',
      concept:
          'A limit describes the value a function approaches as the input approaches some value. Continuity means no breaks in the function.',
      keyPoints: [
        'lim(x→a) f(x) = L means f(x) approaches L as x approaches a',
        'Functions are continuous if lim = f(a)',
        'L\'Hôpital\'s rule for indeterminate forms',
      ],
      formula: 'lim(x→a) [f(x)/g(x)] = f\'(a)/g\'(a) if 0/0 form',
      examples: [
        Example(
          problem: 'Find lim(x→2) (x²-4)/(x-2)',
          solution: '4',
          explanation: 'Factor: (x+2)(x-2)/(x-2) = x+2 → 4 as x→2.',
        ),
      ],
      practiceProblems: ['lim(x→0) sin(x)/x', 'lim(x→∞) (3x²+2)/(x²-1)'],
      difficulty: 'Beginner',
    ),
    'Derivatives': TopicContent(
      id: 'derivatives',
      title: 'Derivatives',
      description: 'Rate of change and slope of functions',
      concept:
          'The derivative f\'(x) represents the instantaneous rate of change of f(x) at any point.',
      keyPoints: [
        'Power rule: d/dx[xⁿ] = nxⁿ⁻¹',
        'Product rule: d/dx[uv] = u\'v + uv\'',
        'Chain rule: d/dx[f(g(x))] = f\'(g(x))·g\'(x)',
      ],
      formula: 'd/dx[xⁿ] = nxⁿ⁻¹',
      examples: [
        Example(
          problem: 'Find derivative of f(x) = 3x⁴ + 2x² - 5',
          solution: 'f\'(x) = 12x³ + 4x',
          explanation: 'Apply power rule to each term: 3·4x³ + 2·2x - 0.',
        ),
      ],
      practiceProblems: ['d/dx[e^x]', 'd/dx[ln(x)]', 'd/dx[sin(x)]'],
      difficulty: 'Intermediate',
    ),
    'Applications of Derivatives': TopicContent(
      id: 'applications_derivatives',
      title: 'Applications of Derivatives',
      description: 'Using derivatives to solve real-world problems',
      concept:
          'Derivatives help find maxima, minima, and analyze function behavior.',
      keyPoints: [
        'Critical points where f\'(x) = 0 or undefined',
        'First derivative test for increasing/decreasing',
        'Second derivative test for concavity',
      ],
      formula: 'f\'(c) = 0 at local maxima/minima',
      examples: [
        Example(
          problem: 'Find maximum of f(x) = -x² + 4x',
          solution: 'Maximum at x = 2, f(2) = 4',
          explanation:
              'f\'(x) = -2x + 4 = 0 → x = 2. f\'\'(x) = -2 < 0, so maximum.',
        ),
      ],
      practiceProblems: [
        'Find minimum of x² - 6x + 9',
        'Optimize rectangle with perimeter 20'
      ],
      difficulty: 'Intermediate',
    ),
    'Integrals': TopicContent(
      id: 'integrals',
      title: 'Integrals',
      description: 'Area under curves and accumulation',
      concept:
          'Integration is the reverse of differentiation, used to find areas and accumulated quantities.',
      keyPoints: [
        '∫xⁿ dx = xⁿ⁺¹/(n+1) + C (n ≠ -1)',
        'Definite integrals give exact area',
        'Fundamental Theorem: ∫[a,b] f(x)dx = F(b) - F(a)',
      ],
      formula: '∫xⁿ dx = xⁿ⁺¹/(n+1) + C',
      examples: [
        Example(
          problem: 'Find ∫(3x² + 2x)dx',
          solution: 'x³ + x² + C',
          explanation: 'Apply power rule: 3x³/3 + 2x²/2 + C = x³ + x² + C.',
        ),
      ],
      practiceProblems: ['∫e^x dx', '∫(1/x)dx', '∫[0,1] x² dx'],
      difficulty: 'Intermediate',
    ),
    'Applications of Integrals': TopicContent(
      id: 'applications_integrals',
      title: 'Applications of Integrals',
      description: 'Using integration to solve practical problems',
      concept:
          'Integrals calculate areas, volumes, work, centers of mass, and more.',
      keyPoints: [
        'Area between curves: ∫[f(x)-g(x)]dx',
        'Volume by disks: π∫[f(x)]²dx',
        'Arc length: ∫√(1 + [f\'(x)]²)dx',
      ],
      formula: 'Volume = π∫[a,b] [f(x)]²dx',
      examples: [
        Example(
          problem: 'Find area under y = x² from 0 to 2',
          solution: '8/3 ≈ 2.67',
          explanation: '∫[0,2] x²dx = [x³/3]₀² = 8/3 - 0 = 8/3.',
        ),
      ],
      practiceProblems: [
        'Area between y=x² and y=x',
        'Volume of sphere by integration'
      ],
      difficulty: 'Advanced',
    ),
    'Differential Equations': TopicContent(
      id: 'differential_equations',
      title: 'Differential Equations',
      description: 'Equations involving derivatives of unknown functions',
      concept:
          'Differential equations relate a function to its derivatives, modeling real-world phenomena.',
      keyPoints: [
        'First-order: dy/dx = f(x,y)',
        'Separable equations can be solved by integration',
        'Linear equations use integrating factor',
      ],
      formula:
          'dy/dx + P(x)y = Q(x), solution: y = e^(-∫Pdx)[∫Qe^(∫Pdx)dx + C]',
      examples: [
        Example(
          problem: 'Solve dy/dx = 2x',
          solution: 'y = x² + C',
          explanation: 'Integrate both sides: ∫dy = ∫2xdx → y = x² + C.',
        ),
      ],
      practiceProblems: ['dy/dx = y', 'dy/dx + 2y = 4', 'y\'\' + y = 0'],
      difficulty: 'Advanced',
    ),
    'Multivariable Calculus': TopicContent(
      id: 'multivariable_calculus',
      title: 'Multivariable Calculus',
      description: 'Calculus with functions of multiple variables',
      concept:
          'Extends calculus to functions with multiple inputs, using partial derivatives and multiple integrals.',
      keyPoints: [
        'Partial derivatives: differentiate with respect to one variable',
        'Gradient points in direction of steepest ascent',
        'Double/triple integrals for higher dimensions',
      ],
      formula: '∇f = (∂f/∂x, ∂f/∂y, ∂f/∂z)',
      examples: [
        Example(
          problem: 'Find ∂f/∂x for f(x,y) = x²y + y³',
          solution: '2xy',
          explanation: 'Treat y as constant: d/dx[x²y] = 2xy, d/dx[y³] = 0.',
        ),
      ],
      practiceProblems: ['∂/∂y[x²y + y³]', 'Find gradient of x² + y²'],
      difficulty: 'Advanced',
    ),
    'Vector Calculus': TopicContent(
      id: 'vector_calculus',
      title: 'Vector Calculus',
      description: 'Calculus with vector fields',
      concept:
          'Vector calculus deals with differentiation and integration of vector fields, essential for physics and engineering.',
      keyPoints: [
        'Divergence: ∇·F measures source/sink',
        'Curl: ∇×F measures rotation',
        'Green\'s, Stokes\', and Divergence theorems',
      ],
      formula: '∇·F = ∂F₁/∂x + ∂F₂/∂y + ∂F₃/∂z',
      examples: [
        Example(
          problem: 'Find divergence of F = (x², y², z²)',
          solution: '2x + 2y + 2z',
          explanation: '∂(x²)/∂x + ∂(y²)/∂y + ∂(z²)/∂z = 2x + 2y + 2z.',
        ),
      ],
      practiceProblems: [
        'Curl of (y, -x, 0)',
        'Line integral around unit circle'
      ],
      difficulty: 'Graduate',
    ),
  },

  // ========== STATISTICS (NEW) ==========
  'statistics': {
    'Descriptive Statistics': TopicContent(
      id: 'descriptive_statistics',
      title: 'Descriptive Statistics',
      description: 'Summarizing and describing data',
      concept:
          'Descriptive statistics summarize data using measures of central tendency and spread.',
      keyPoints: [
        'Mean: average of all values',
        'Median: middle value when sorted',
        'Standard deviation measures spread',
      ],
      formula: 'Mean = Σx/n, SD = √[Σ(x-mean)²/n]',
      examples: [
        Example(
          problem: 'Find mean of 2, 4, 6, 8, 10',
          solution: '6',
          explanation: '(2+4+6+8+10)/5 = 30/5 = 6.',
        ),
      ],
      practiceProblems: [
        'Find median of 1,3,5,7,9',
        'Standard deviation of 2,4,6'
      ],
      difficulty: 'Beginner',
    ),
    'Probability Theory': TopicContent(
      id: 'probability_theory',
      title: 'Probability Theory',
      description: 'Mathematical foundation for randomness',
      concept:
          'Probability quantifies likelihood of events, from 0 (impossible) to 1 (certain).',
      keyPoints: [
        'P(A) = favorable outcomes / total outcomes',
        'P(A∪B) = P(A) + P(B) - P(A∩B)',
        'Conditional probability: P(A|B) = P(A∩B)/P(B)',
      ],
      formula: 'P(A|B) = P(A∩B) / P(B)',
      examples: [
        Example(
          problem: 'Probability of rolling a 6 on fair die',
          solution: '1/6',
          explanation: 'One favorable outcome out of six possible outcomes.',
        ),
      ],
      practiceProblems: ['P(heads) in coin flip', 'P(sum=7) with two dice'],
      difficulty: 'Beginner',
    ),
    'Random Variables': TopicContent(
      id: 'random_variables',
      title: 'Random Variables',
      description:
          'Variables whose values depend on outcomes of random phenomena',
      concept:
          'Random variables assign numerical values to outcomes of random processes.',
      keyPoints: [
        'Discrete: countable values (e.g., die roll)',
        'Continuous: any value in range (e.g., height)',
        'Expected value E[X] = Σx·P(X=x)',
      ],
      formula: 'E[X] = Σx·P(X=x), Var(X) = E[X²] - (E[X])²',
      examples: [
        Example(
          problem: 'Expected value of die roll',
          solution: '3.5',
          explanation: 'E[X] = (1+2+3+4+5+6)/6 = 21/6 = 3.5.',
        ),
      ],
      practiceProblems: ['E[X] for coin flip (0,1)', 'Var(X) for die roll'],
      difficulty: 'Intermediate',
    ),
    'Probability Distributions': TopicContent(
      id: 'probability_distributions',
      title: 'Probability Distributions',
      description: 'Functions showing probabilities of different outcomes',
      concept:
          'Distributions describe how probabilities are spread over values of a random variable.',
      keyPoints: [
        'Normal distribution: bell curve, symmetric',
        'Binomial: n independent trials, success/failure',
        'Poisson: events in fixed interval',
      ],
      formula: 'Normal: f(x) = (1/σ√2π)e^(-(x-μ)²/2σ²)',
      examples: [
        Example(
          problem: 'P(Z < 0) for standard normal',
          solution: '0.5',
          explanation:
              'Standard normal is symmetric about 0, so half the area is below 0.',
        ),
      ],
      practiceProblems: [
        'P(X=2) for Binomial(5,0.3)',
        'Find z-score for 95th percentile'
      ],
      difficulty: 'Intermediate',
    ),
    'Hypothesis Testing': TopicContent(
      id: 'hypothesis_testing',
      title: 'Hypothesis Testing',
      description: 'Statistical method for making decisions',
      concept:
          'Tests whether data supports a claim about a population parameter.',
      keyPoints: [
        'Null hypothesis H₀: default assumption',
        'Alternative H₁: what we want to prove',
        'p-value < α (0.05) → reject H₀',
      ],
      formula: 'z = (x̄ - μ₀)/(σ/√n)',
      examples: [
        Example(
          problem: 'Test if mean > 50 with x̄=55, σ=10, n=25',
          solution: 'z = 2.5, p < 0.05 → reject H₀',
          explanation:
              'z = (55-50)/(10/5) = 5/2 = 2.5. Critical value is 1.645.',
        ),
      ],
      practiceProblems: ['One-sample t-test', 'Chi-square goodness of fit'],
      difficulty: 'Advanced',
    ),
    'Regression Analysis': TopicContent(
      id: 'regression_analysis',
      title: 'Regression Analysis',
      description: 'Modeling relationships between variables',
      concept:
          'Regression finds the best-fit line/curve to predict one variable from another.',
      keyPoints: [
        'Linear: y = mx + b',
        'Least squares minimizes sum of squared errors',
        'R² measures goodness of fit',
      ],
      formula: 'y = β₀ + β₁x + ε, β₁ = Σ(x-x̄)(y-ȳ)/Σ(x-x̄)²',
      examples: [
        Example(
          problem: 'Find line through (1,2), (2,4), (3,5)',
          solution: 'y = 1.5x + 0.5',
          explanation: 'Using least squares formulas or calculator.',
        ),
      ],
      practiceProblems: ['Correlation coefficient', 'Predict y when x=10'],
      difficulty: 'Intermediate',
    ),
    'Bayesian Statistics': TopicContent(
      id: 'bayesian_statistics',
      title: 'Bayesian Statistics',
      description: 'Updating beliefs with evidence',
      concept:
          'Bayesian methods update prior probabilities with new data using Bayes\' theorem.',
      keyPoints: [
        'Prior: initial belief P(H)',
        'Likelihood: P(D|H)',
        'Posterior: P(H|D) ∝ P(D|H)·P(H)',
      ],
      formula: 'P(H|D) = P(D|H)·P(H) / P(D)',
      examples: [
        Example(
          problem: 'P(Disease|Positive) with 1% prevalence, 95% accuracy',
          solution: '~16%',
          explanation:
              'Using Bayes: (0.95×0.01)/(0.95×0.01 + 0.05×0.99) ≈ 0.16.',
        ),
      ],
      practiceProblems: [
        'Update prior with new data',
        'Compare Bayesian vs Frequentist'
      ],
      difficulty: 'Advanced',
    ),
    'Statistical Inference': TopicContent(
      id: 'statistical_inference',
      title: 'Statistical Inference',
      description: 'Drawing conclusions about populations from samples',
      concept:
          'Uses sample statistics to estimate population parameters with confidence intervals.',
      keyPoints: [
        'Confidence intervals estimate range for parameter',
        'Central Limit Theorem: sample means → normal',
        'Margin of error = z*(σ/√n)',
      ],
      formula: 'CI = x̄ ± z*(σ/√n)',
      examples: [
        Example(
          problem: '95% CI for mean with x̄=50, σ=10, n=100',
          solution: '(48.04, 51.96)',
          explanation: '50 ± 1.96*(10/10) = 50 ± 1.96 → (48.04, 51.96).',
        ),
      ],
      practiceProblems: [
        '99% CI calculation',
        'Required sample size for margin=2'
      ],
      difficulty: 'Intermediate',
    ),
  },

  // ========== LINEAR ALGEBRA (NEW) ==========
  'linear_algebra': {
    'Systems of Equations': TopicContent(
      id: 'systems_equations',
      title: 'Systems of Equations',
      description: 'Solving multiple equations simultaneously',
      concept:
          'Systems of linear equations can be solved using substitution, elimination, or matrices.',
      keyPoints: [
        'Gaussian elimination: row operations to reduce matrix',
        'Unique solution when det ≠ 0',
        'Infinite solutions when equations are dependent',
      ],
      formula: 'Ax = b, solution: x = A⁻¹b (if A invertible)',
      examples: [
        Example(
          problem: 'Solve: 2x + y = 5, x - y = 1',
          solution: 'x = 2, y = 1',
          explanation:
              'Add equations: 3x = 6 → x = 2. Substitute: 2 - y = 1 → y = 1.',
        ),
      ],
      practiceProblems: ['3x + 2y = 12, x - y = 1', 'System with 3 variables'],
      difficulty: 'Beginner',
    ),
    'Matrix Operations': TopicContent(
      id: 'matrix_operations',
      title: 'Matrix Operations',
      description: 'Addition, multiplication, and inversion of matrices',
      concept:
          'Matrices are rectangular arrays of numbers with special operations.',
      keyPoints: [
        'Addition: element-wise',
        'Multiplication: row × column',
        'Inverse exists only for square matrices with det ≠ 0',
      ],
      formula: '(AB)ᵢⱼ = Σₖ AᵢₖBₖⱼ',
      examples: [
        Example(
          problem: 'Multiply [[1,2],[3,4]] × [[5,6],[7,8]]',
          solution: '[[19,22],[43,50]]',
          explanation: 'First row: [1·5+2·7, 1·6+2·8] = [19, 22].',
        ),
      ],
      practiceProblems: [
        'Find determinant of 2×2',
        'Matrix inverse of [[2,1],[1,1]]'
      ],
      difficulty: 'Intermediate',
    ),
    'Vector Spaces': TopicContent(
      id: 'vector_spaces',
      title: 'Vector Spaces',
      description: 'Abstract spaces with vector operations',
      concept:
          'Vector spaces are sets of vectors closed under addition and scalar multiplication.',
      keyPoints: [
        'Must contain zero vector',
        'Closed under addition and scalar multiplication',
        'Basis: linearly independent set that spans space',
      ],
      formula: 'dim(V) = number of vectors in basis',
      examples: [
        Example(
          problem: 'Is {(1,0), (0,1)} a basis for R²?',
          solution: 'Yes',
          explanation: 'Linearly independent and spans all of R².',
        ),
      ],
      practiceProblems: [
        'Check if vectors are linearly independent',
        'Find basis for subspace'
      ],
      difficulty: 'Advanced',
    ),
    'Linear Transformations': TopicContent(
      id: 'linear_transformations',
      title: 'Linear Transformations',
      description: 'Functions between vector spaces preserving structure',
      concept:
          'Linear transformations preserve vector addition and scalar multiplication.',
      keyPoints: [
        'T(u+v) = T(u) + T(v)',
        'T(cu) = cT(u)',
        'Represented by matrices',
      ],
      formula: 'T(x) = Ax, where A is transformation matrix',
      examples: [
        Example(
          problem: 'Find matrix for rotation by 90°',
          solution: '[[0,-1],[1,0]]',
          explanation: 'Rotates (1,0) to (0,1) and (0,1) to (-1,0).',
        ),
      ],
      practiceProblems: ['Reflection matrix', 'Projection onto x-axis'],
      difficulty: 'Intermediate',
    ),
    'Eigenvalues & Eigenvectors': TopicContent(
      id: 'eigenvalues_eigenvectors',
      title: 'Eigenvalues & Eigenvectors',
      description: 'Special vectors that only scale under transformation',
      concept:
          'Eigenvectors are vectors that change only in magnitude, not direction, when transformed.',
      keyPoints: [
        'Av = λv, where λ is eigenvalue',
        'Solve det(A - λI) = 0 to find eigenvalues',
        'Used in PCA, stability analysis, quantum mechanics',
      ],
      formula: 'det(A - λI) = 0',
      examples: [
        Example(
          problem: 'Find eigenvalues of [[2,1],[1,2]]',
          solution: 'λ = 3, 1',
          explanation: 'det([[2-λ,1],[1,2-λ]]) = (2-λ)² - 1 = 0 → λ = 3 or 1.',
        ),
      ],
      practiceProblems: [
        'Eigenvalues of diagonal matrix',
        'Find eigenvector for λ=3'
      ],
      difficulty: 'Advanced',
    ),
    'Orthogonality': TopicContent(
      id: 'orthogonality',
      title: 'Orthogonality',
      description: 'Perpendicular vectors and orthogonal projections',
      concept:
          'Orthogonal vectors have dot product zero. Orthogonal projections decompose vectors.',
      keyPoints: [
        'u·v = 0 means orthogonal',
        'Gram-Schmidt process for orthogonalization',
        'Projection: proj_u(v) = (u·v/u·u)u',
      ],
      formula: 'proj_u(v) = (u·v / ||u||²) u',
      examples: [
        Example(
          problem: 'Are (1,2) and (-2,1) orthogonal?',
          solution: 'Yes',
          explanation: 'Dot product: 1(-2) + 2(1) = -2 + 2 = 0.',
        ),
      ],
      practiceProblems: [
        'Find orthogonal complement',
        'Gram-Schmidt on {(1,1), (1,0)}'
      ],
      difficulty: 'Advanced',
    ),
    'Determinants': TopicContent(
      id: 'determinants',
      title: 'Determinants',
      description: 'Scalar value determining matrix properties',
      concept:
          'Determinant indicates if matrix is invertible and gives scaling factor of transformation.',
      keyPoints: [
        'det(A) ≠ 0 ↔ A is invertible',
        'det(AB) = det(A)det(B)',
        'Geometrically: area/volume scaling factor',
      ],
      formula: 'det([[a,b],[c,d]]) = ad - bc',
      examples: [
        Example(
          problem: 'Find det([[3,1],[2,4]])',
          solution: '10',
          explanation: '3·4 - 1·2 = 12 - 2 = 10.',
        ),
      ],
      practiceProblems: ['det of 3×3 matrix', 'det(A⁻¹) if det(A)=5'],
      difficulty: 'Intermediate',
    ),
    'Matrix Decomposition': TopicContent(
      id: 'matrix_decomposition',
      title: 'Matrix Decomposition',
      description: 'Breaking matrices into simpler components',
      concept:
          'Decompositions like LU, QR, SVD simplify solving systems and analyzing matrices.',
      keyPoints: [
        'LU: A = LU (lower × upper triangular)',
        'QR: A = QR (orthogonal × upper triangular)',
        'SVD: A = UΣVᵀ (most general)',
      ],
      formula: 'A = UΣVᵀ (Singular Value Decomposition)',
      examples: [
        Example(
          problem: 'LU decomposition of [[2,1],[4,3]]',
          solution: 'L=[[1,0],[2,1]], U=[[2,1],[0,1]]',
          explanation:
              'L has multipliers, U is upper triangular from elimination.',
        ),
      ],
      practiceProblems: ['QR decomposition', 'Find singular values'],
      difficulty: 'Advanced',
    ),
  },

  // ========== ADVANCED MATHEMATICS (NEW) ==========
  'advanced': {
    'Real Analysis': TopicContent(
      id: 'real_analysis',
      title: 'Real Analysis',
      description: 'Rigorous study of real numbers and functions',
      concept:
          'Real analysis provides the theoretical foundation for calculus using rigorous proofs.',
      keyPoints: [
        'ε-δ definition of limits',
        'Completeness of real numbers',
        'Uniform continuity and convergence',
      ],
      formula: 'lim(x→a) f(x) = L iff ∀ε>0, ∃δ>0: |x-a|<δ → |f(x)-L|<ε',
      examples: [
        Example(
          problem: 'Prove f(x) = x² is continuous at x=2',
          solution: 'Given ε, choose δ = ε/5',
          explanation: '|x²-4| = |x+2||x-2| < 5|x-2| < ε if |x-2| < ε/5.',
        ),
      ],
      practiceProblems: ['Prove √2 is irrational', 'Show sequence converges'],
      difficulty: 'Advanced',
    ),
    'Abstract Algebra': TopicContent(
      id: 'abstract_algebra',
      title: 'Abstract Algebra',
      description: 'Algebraic structures like groups, rings, and fields',
      concept:
          'Abstract algebra studies algebraic structures and their properties.',
      keyPoints: [
        'Group: set with binary operation satisfying axioms',
        'Ring: group with additional multiplication',
        'Field: ring where all non-zero elements have inverses',
      ],
      formula: 'Group axioms: closure, associativity, identity, inverse',
      examples: [
        Example(
          problem: 'Is (Z, +) a group?',
          solution: 'Yes',
          explanation:
              'Integers under addition: closed, associative, 0 is identity, -n is inverse.',
        ),
      ],
      practiceProblems: ['Prove (Z₅, +) is cyclic', 'Find subgroups of S₃'],
      difficulty: 'Advanced',
    ),
    'Topology': TopicContent(
      id: 'topology',
      title: 'Topology',
      description:
          'Study of properties preserved under continuous deformations',
      concept:
          'Topology studies spatial properties invariant under stretching and bending.',
      keyPoints: [
        'Open sets define topology',
        'Continuous functions preserve open sets',
        'Homeomorphism: spaces with same topology',
      ],
      formula: 'f: X→Y continuous iff f⁻¹(U) open for all open U in Y',
      examples: [
        Example(
          problem: 'Is (0,1) homeomorphic to R?',
          solution: 'Yes',
          explanation:
              'Both are open intervals, can be mapped via tan(π(x-0.5)).',
        ),
      ],
      practiceProblems: ['Prove [0,1] is compact', 'Find connected components'],
      difficulty: 'Advanced',
    ),
    'Number Theory': TopicContent(
      id: 'number_theory',
      title: 'Number Theory',
      description: 'Properties and relationships of integers',
      concept:
          'Number theory studies divisibility, primes, congruences, and Diophantine equations.',
      keyPoints: [
        'Fundamental Theorem: unique prime factorization',
        'GCD using Euclidean algorithm',
        'Modular arithmetic: a ≡ b (mod n)',
      ],
      formula: 'a ≡ b (mod n) iff n divides (a-b)',
      examples: [
        Example(
          problem: 'Find gcd(48, 18)',
          solution: '6',
          explanation: '48 = 2·18 + 12, 18 = 1·12 + 6, 12 = 2·6 + 0. GCD is 6.',
        ),
      ],
      practiceProblems: ['Find 3^100 mod 7', 'Prove infinitely many primes'],
      difficulty: 'Intermediate',
    ),
    'Discrete Mathematics': TopicContent(
      id: 'discrete_mathematics',
      title: 'Discrete Mathematics',
      description: 'Mathematics of discrete (non-continuous) structures',
      concept:
          'Discrete math deals with countable sets, graphs, logic, and combinatorics.',
      keyPoints: [
        'Combinatorics: counting arrangements',
        'Graph theory: vertices and edges',
        'Logic: propositions, truth tables, proofs',
      ],
      formula: 'P(n,r) = n!/(n-r)!, C(n,r) = n!/[r!(n-r)!]',
      examples: [
        Example(
          problem: 'How many ways to arrange 5 books?',
          solution: '120',
          explanation: '5! = 5×4×3×2×1 = 120 permutations.',
        ),
      ],
      practiceProblems: ['P(10,3)', 'C(10,3)', 'Handshake problem'],
      difficulty: 'Intermediate',
    ),
    'Graph Theory': TopicContent(
      id: 'graph_theory',
      title: 'Graph Theory',
      description: 'Study of graphs and networks',
      concept:
          'Graphs model pairwise relationships between objects using vertices and edges.',
      keyPoints: [
        'Euler path: traverse every edge exactly once',
        'Hamiltonian path: visit every vertex exactly once',
        'Planar graphs: can be drawn without crossings',
      ],
      formula: 'Euler\'s formula: V - E + F = 2 (for planar graphs)',
      examples: [
        Example(
          problem: 'Does K₅ (complete graph on 5 vertices) have Euler path?',
          solution: 'No',
          explanation:
              'All vertices have degree 4 (even), but for Euler path need exactly 0 or 2 odd degree vertices.',
        ),
      ],
      practiceProblems: [
        'Shortest path in weighted graph',
        'Check if graph is bipartite'
      ],
      difficulty: 'Intermediate',
    ),
    'Combinatorics': TopicContent(
      id: 'combinatorics',
      title: 'Combinatorics',
      description: 'Counting and arranging objects',
      concept:
          'Combinatorics studies counting, arrangement, and combination of discrete structures.',
      keyPoints: [
        'Addition principle: OR means add',
        'Multiplication principle: AND means multiply',
        'Inclusion-exclusion for overlapping sets',
      ],
      formula: '|A∪B| = |A| + |B| - |A∩B|',
      examples: [
        Example(
          problem: 'How many 4-letter codes from 26 letters?',
          solution: '456,976',
          explanation: '26⁴ = 26×26×26×26 = 456,976 (repetition allowed).',
        ),
      ],
      practiceProblems: ['Committee selection', 'Pigeonhole principle'],
      difficulty: 'Intermediate',
    ),
    'Mathematical Logic': TopicContent(
      id: 'mathematical_logic',
      title: 'Mathematical Logic',
      description: 'Formal study of reasoning and proof',
      concept:
          'Mathematical logic formalizes reasoning using symbolic notation and rules of inference.',
      keyPoints: [
        'Propositional logic: AND, OR, NOT, IMPLIES',
        'Predicate logic: quantifiers ∀, ∃',
        'Proof techniques: direct, contradiction, induction',
      ],
      formula: '¬(A∧B) ≡ ¬A∨¬B (De Morgan\'s Law)',
      examples: [
        Example(
          problem: 'Prove by induction: 1+2+...+n = n(n+1)/2',
          solution:
              'Base: n=1, 1=1. Inductive step: assume for n, prove for n+1.',
          explanation:
              'Add (n+1) to both sides: n(n+1)/2 + (n+1) = (n+1)(n+2)/2.',
        ),
      ],
      practiceProblems: [
        'Truth table for (A∧B)→C',
        'Prove √2 irrational by contradiction'
      ],
      difficulty: 'Advanced',
    ),
  },
};
