class Professional {
  final String id;
  final String name;
  final String specialty; // 'Psikolog Anak', 'Dokter Anak', etc
  final String bio;
  final String profileImageUrl;
  final List<String> expertise;
  final double rating;
  final int yearsOfExperience;
  final List<String> availableSlots; // ISO 8601 format

  Professional({
    required this.id,
    required this.name,
    required this.specialty,
    required this.bio,
    required this.profileImageUrl,
    required this.expertise,
    required this.rating,
    required this.yearsOfExperience,
    required this.availableSlots,
  });
}

class Consultation {
  final String id;
  final String professionalId;
  final String professional;
  final String specialty;
  final DateTime scheduledTime;
  final String consultationType; // 'chat', 'video'
  final String status; // 'scheduled', 'completed', 'cancelled'
  final String? notes;

  Consultation({
    required this.id,
    required this.professionalId,
    required this.professional,
    required this.specialty,
    required this.scheduledTime,
    required this.consultationType,
    required this.status,
    this.notes,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'professionalId': professionalId,
      'professional': professional,
      'specialty': specialty,
      'scheduledTime': scheduledTime.toIso8601String(),
      'consultationType': consultationType,
      'status': status,
      'notes': notes,
    };
  }

  factory Consultation.fromMap(Map<String, dynamic> map) {
    return Consultation(
      id: map['id'],
      professionalId: map['professionalId'],
      professional: map['professional'],
      specialty: map['specialty'],
      scheduledTime: DateTime.parse(map['scheduledTime']),
      consultationType: map['consultationType'],
      status: map['status'],
      notes: map['notes'],
    );
  }
}
