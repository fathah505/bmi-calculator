enum Gender { male, female }

class BMIModel {
  final double weight;
  final double height;
  final double bmi;
  final String category;
  final String description;
  final Gender gender;
  final String recommendation;

  BMIModel({
    required this.weight,
    required this.height,
    required this.bmi,
    required this.category,
    required this.description,
    required this.gender,
    required this.recommendation,
  });

  static BMIModel calculate(double weight, double height, Gender gender) {
    double bmi = weight / (height * height);
    
    String category;
    String description;
    String recommendation;

    if (gender == Gender.female) {
      if (bmi < 18.5) {
        category = 'Underweight';
        description = 'Berat badan kurang dari normal';
        recommendation = 'Konsultasi dengan ahli gizi untuk menambah berat badan yang sehat';
      } else if (bmi < 24) {
        category = 'Normal';
        description = 'Berat badan ideal untuk wanita';
        recommendation = 'Pertahankan pola hidup sehat dengan olahraga teratur';
      } else if (bmi < 28.5) {
        category = 'Overweight';
        description = 'Berat badan berlebih';
        recommendation = 'Mulai program diet seimbang dan olahraga kardio';
      } else {
        category = 'Obese';
        description = 'Obesitas - perlu perhatian khusus';
        recommendation = 'Konsultasi dokter untuk program penurunan berat badan';
      }
    } else {
      if (bmi < 18.5) {
        category = 'Underweight';
        description = 'Berat badan kurang dari normal';
        recommendation = 'Fokus pada latihan kekuatan dan asupan protein tinggi';
      } else if (bmi < 25) {
        category = 'Normal';
        description = 'Berat badan ideal untuk pria';
        recommendation = 'Pertahankan dengan latihan kekuatan dan kardio seimbang';
      } else if (bmi < 30) {
        category = 'Overweight';
        description = 'Berat badan berlebih';
        recommendation = 'Kombinasi latihan kardio intensif dan diet protein tinggi';
      } else {
        category = 'Obese';
        description = 'Obesitas - perlu perhatian khusus';
        recommendation = 'Konsultasi dokter dan ahli gizi untuk program komprehensif';
      }
    }

    return BMIModel(
      weight: weight,
      height: height,
      bmi: bmi,
      category: category,
      description: description,
      gender: gender,
      recommendation: recommendation,
    );
  }
}