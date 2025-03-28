# This file should ensure the existence of records required to run the application in every environment (production,
# development, test). The code here should be idempotent so that it can be executed at any point in every environment.
# The data can then be loaded with the bin/rails db:seed command (or created alongside the database with db:setup).
#
# Example:
#
#   ["Action", "Comedy", "Drama", "Horror"].each do |genre_name|
#     MovieGenre.find_or_create_by!(name: genre_name)
#   end
# Наповнення таблиці cities
[
  { city: 'Харків' },
  { city: 'Дніпро' },
  { city: 'Київ' }
].each do |city_data|
  City.find_or_create_by!(city_data)
end

# Наповнення таблиці languages
[
  { language: 'Українська' },
  { language: 'Англійська' }
].each do |language_data|
  Language.find_or_create_by!(language_data)
end

# Наповнення таблиці prices
[
  { price: 250.0 },
  { price: 300.0 },
  { price: 350.0 },
  { price: 400.0 },
  { price: 450.0 },
  { price: 500.0 },
  { price: 800.0 },
  { price: 850.0 }
].each do |price_data|
  Price.find_or_create_by!(price_data)
end

# Наповнення таблиці events
[
  { city_id: 2, topic: 'Флористика' },
  { city_id: 3, topic: 'Флористика' },
  { city_id: 2, topic: 'Гончарство' },
  { city_id: 1, topic: 'Гончарство' },
  { city_id: 3, topic: 'Скраб-букінг' },
  { city_id: 3, topic: 'Вʼязання' },
  { city_id: 1, topic: 'Вʼязання' },
  { city_id: 2, topic: 'Малювання' },
  { city_id: 3, topic: 'Малювання' },
  { city_id: 1, topic: 'Малювання' },
  { city_id: 2, topic: 'Бісероплетіння' },
  { city_id: 1, topic: 'Бісероплетіння' }
].each do |event_data|
  Event.find_or_create_by!(event_data)
end

# Наповнення таблиці amount_groups
[
  { min: 2, max: 6 },
  { min: 5, max: 10 },
  { min: 10, max: 15 }
].each do |amount_group_data|
  AmountGroup.find_or_create_by!(amount_group_data)
end

# Наповнення таблиці categories_of_visitors
[
  { amount_group_id: 1, categories: 'Діти' },
  { amount_group_id: 2, categories: 'Діти' },
  { amount_group_id: 3, categories: 'Діти' },
  { amount_group_id: 2, categories: 'Дорослі' },
  { amount_group_id: 3, categories: 'Дорослі' },
  { amount_group_id: 1, categories: 'Сімейні' },
  { amount_group_id: 2, categories: 'Сімейні' },
  { amount_group_id: 1, categories: 'Пари' }
].each do |category_data|
  CategoryOfVisitor.find_or_create_by!(category_data)
end

# Наповнення таблиці types_mks
[
  { type_name: 'Індивідуальний' },
  { type_name: 'Груповий' }
].each do |type_data|
  TypeMk.find_or_create_by!(type_data)
end


# Наповнення таблиці FORMATS
[
  { language_id: 1, format: 'ОФЛАЙН' },
  { language_id: 1, format: 'ОНЛАЙН' },
  { language_id: 2, format: 'ОНЛАЙН' }
].each do |format_data|
  Format.find_or_create_by!(format_data)
end

# Наповнення таблиці CLIENTS_PHONE
[
  { phone: '+380679999999' },
  { phone: '+380967777777' },
  { phone: '+380445555555' },
  { phone: '+380671111111' },
  { phone: '+380443333333' }
].each do |client_phone_data|
  ClientPhone.find_or_create_by!(client_phone_data)
end



# Наповнення таблиці GROUP
[
  { group_name: 'Group1' },
  { group_name: 'Group2' },
  { group_name: 'Group3' },
  { group_name: 'Group4' },
  { group_name: 'Group5' }
].each do |group_data|
  Group.find_or_create_by!(group_data)
end


# Наповнення таблиці CLIENTS
[
  { group_id: 1, first_name: 'Nasty', last_name: 'Batina', client_phone_id: 1, email: 'nasty657@gmail.com' },
  { group_id: 1, first_name: 'Dany', last_name: 'Sushko', client_phone_id: 2, email: 'sushko8722@gmail.com' },
  { group_id: 1, first_name: 'Sonya', last_name: 'Kirnos', client_phone_id: 3, email: 'sonyakirnos@gmail.com' },
  { group_id: 2, first_name: 'Pavel', last_name: 'Polishuk', client_phone_id: 4, email: 'pavel17682634@gmail.com' },
  { group_id: 2, first_name: 'Artem', last_name: 'Chvertka', client_phone_id: 5, email: 'artemchvertka836@gmail.com' }
].each do |client_data|
  Client.find_or_create_by!(client_data)
end

# Наповнення таблиці CLIENTS_MASTER_CLASS
#[
#  { client_id: 1, master_class_id: 3, booking_date: '2024-12-12' },
#  { client_id: 2, master_class_id: 3, booking_date: '2024-12-12' },
#  { client_id: 3, master_class_id: 3, booking_date: '2024-12-12' },
#  {  client_id: 4, master_class_id: 7, booking_date: '2024-11-29' },
#  { client_id: 5, master_class_id: 7, booking_date: '2024-11-29' }
#].each do |clients_master_class_data|
#  ClientMasterClass.find_or_create_by!(clients_master_class_data)
#end


# Наповнення таблиці HOLDING_TIME
[
  { time: '16:45 - 17:45', day: 'Вт, Чт, Нд' },
  { time: '13:45 - 14:45', day: 'Пн, Ср, Пт, Сб' },
  { time: '18:00 - 19:00', day: 'Пн, Ср, Пт' },
  { time: '11:15 - 12:15', day: 'Вт, Чт, Нд' },
  { time: '12:30 - 13:30', day: 'Пн, Ср, Пт, Сб' },
  { time: '19:15 - 20:15', day: 'Вт, Чт, Нд' },
  { time: '20:30 - 21:30', day: 'Пн, Ср, Пт' }
].each do |holding_time_data|
  HoldingTime.find_or_create_by!(holding_time_data)
end

# Для виведення даних із днями тижня:
HoldingTime.all.each do |record|
  if record.day.present?
    days = record.day.split(', ').map(&:strip)
    puts "ID: #{record.id}, Time: #{record.time}, Days: #{days.join(', ')}"
  else
    puts "ID: #{record.id}, Time: #{record.time}, Days: Not specified"
  end
end


