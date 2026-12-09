class ResponseConstants {
  static const String message = "message";
  static const String status = "status";
  static const String token = "token";
  static const String data = "data";
  static const String questions = "questions";
  static const String id = "id";
  static const String question = "question";
  static const String options = "options";
  static const String answerIndex = "answer_index";
  static const String contacts = "contacts";
  static const String whatsapp = "whatsapp";
  static const String instagram = "instagram";
  static const String gmail = "gmail";
  static const String instructorName = "instructorName";
  static const String liveDoctors = 'live_doctors';
  static const String popularDoctors = 'popular_doctors';
  static const String featuredDoctors = 'featured_doctors';
  static const createdAt = 'created_at';
  static const section = 'section';
  static const name = 'name';
  static const image = 'image';
  static const isLive = 'is_live';
  static const specialty = 'specialty';
  static const rating = 'rating';
  static const coastPerHour = 'coast_per_hour';

  static const doctorId = 'doctor_id';

  static const runningPatients = 'running_patient';
  static const outgoingPatients = 'ongoing_patient';
  static const patients = 'patient';
  static const location = 'location';
  static const services = 'services';

  static const String patientId = "patient_id";
  static const String fullName = "full_name";
  static const String contactNumber = "contact_number";
  static const String profileImageUrl = "profile_image_url";

  static const String appointmentId = 'appointment_id';
  static const String appointmentTime = 'appointment_time';
  static const String dependentName = 'dependent_name';
  static const String dependentImageUrl = 'dependent_image_url';

  // Supported / charitable consultations.
  static const String consultationType = 'consultation_type';
  static const String supportStatus = 'support_status';
  static const String supportDocumentPath = 'support_document_path';
  static const String supportFundId = 'support_fund_id';
  static const String coveredAmount = 'covered_amount';
  static const String supportRequestedAt = 'support_requested_at';
  static const String supportReviewedAt = 'support_reviewed_at';
  static const String supportReviewNote = 'support_review_note';
  static const String supportedAvailableTime = 'supported_available_time';
  static const String hasSupportedConsultations = 'has_supported_consultations';
}

class ResponseCode {
  static const int success = 200;

  static const int noInternetConnection = -6;

  static const int unKnown = -7;
}
