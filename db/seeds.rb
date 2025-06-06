require 'faker'


City.destroy_all
Doctor.destroy_all
Patient.destroy_all
Appointment.destroy_all
Specialty.destroy_all


puts "Génération des cities"
12.times do
    City.create!(
        name: Faker::Address.city,
        zip_code: Faker::Address.zip_code
    )
end

puts "Génération des doctors et patients"
30.times do
  Doctor.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    city_id: City.all.sample.id
  )

  Patient.create!(
    first_name: Faker::Name.first_name,
    last_name:  Faker::Name.last_name,
    city_id: City.all.sample.id

  )
end

puts "Génération des rendez-vous"
55.times do
    Appointment.create!(
        date: Faker::Date.forward(days: 30),
        doctor: Doctor.all.sample,
        patient: Patient.all.sample,
        city_id: City.all.sample.id
    )

end
puts "Génération des spécialités"
specialties = %w[
  Cardiologie
  Dermatologie
  Pédiatrie
  Gynécologie
  Psychiatrie
  Ophtalmologie
  Radiologie
  Oncologie
  Pneumologie
  Neurologie
].map do |name|
  Specialty.create!(name: name)
end

puts "Attribution des spécialités aux docteurs"
Doctor.all.each do |doctor|
  doctor.specialties << specialties.sample(rand(1..3))
end

 puts "Seed réussie"
