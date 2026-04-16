require_relative 'user'
require_relative 'resource'
require_relative 'booking'

user1 = User.new(id: 1, name: "Mahi", role: "student")
user2 = User.new(id: 2, name: "Abel", role: "assistant")

resource1 = Resource.new(id: 1, name: "Projector", category: "electronics")
resource2 = Resource.new(id: 2, name: "Microscope", category: "lab")

booking1 = Booking.new(user: user1, resource: resource1)
puts "#{user1.name} booked #{resource1.name}"

begin
  Booking.new(user: user2, resource: resource1)
rescue BookingError => e
  puts e.message
end

booking1.cancel
puts "Booking cancelled"

booking2 = Booking.new(user: user2, resource: resource1)
puts "#{user2.name} booked #{resource1.name}"