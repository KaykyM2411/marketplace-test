require "faker"

puts "Seeding neighborhoods..."
neighborhoods = []
50.times do
  neighborhoods << Neighborhood.create!(
    name: Faker::Address.unique.community,
    city: Faker::Address.city,
    state: Faker::Address.state_abbr,
    avg_price_per_sqm: rand(3000..15000)
  )
end
puts "  #{neighborhoods.size} neighborhoods created"

puts "Seeding owners..."
owners = []
500.times do
  owners << Owner.create!(
    name: Faker::Name.name,
    email: Faker::Internet.unique.email,
    phone: Faker::PhoneNumber.phone_number,
    avatar_url: "https://i.pravatar.cc/150?u=#{SecureRandom.hex(4)}"
  )
end
puts "  #{owners.size} owners created"

TOTAL = 50_000
BATCH = 1000
puts "Seeding properties (#{TOTAL})..."

statuses = %w[available available available available sold rented]
features_pool = [
  { name: "Piscina", values: ["Sim", "Não"] },
  { name: "Vaga de garagem", values: ["1 vaga", "2 vagas", "3 vagas"] },
  { name: "Portaria 24h", values: ["Sim", "Não"] },
  { name: "Academia", values: ["Sim", "Não"] },
  { name: "Salão de festas", values: ["Sim", "Não"] },
  { name: "Varanda gourmet", values: ["Sim", "Não"] },
  { name: "Sacada", values: ["Sim", "Não"] },
  { name: "Armário embutido", values: ["Sim", "Não"] },
  { name: "Condomínio fechado", values: ["Sim", "Não"] },
  { name: "Elevador", values: ["Sim", "Não"] },
  { name: "Churrasqueira", values: ["Sim", "Não"] },
  { name: "Playground", values: ["Sim", "Não"] },
]

community_names = 1000.times.map { Faker::Address.community }
street_addresses = 2000.times.map { Faker::Address.street_address }
latitudes = 2000.times.map { Faker::Address.latitude }
longitudes = 2000.times.map { Faker::Address.longitude }

batches = TOTAL / BATCH
batches.times do |batch_num|
  puts "  batch #{batch_num + 1}/#{batches} (#{batch_num * BATCH} - #{(batch_num + 1) * BATCH - 1})"

  property_rows = []
  BATCH.times do |offset|
    i = batch_num * BATCH + offset
    neighborhood = neighborhoods.sample
    owner = owners.sample
    bedrooms = rand(1..5)
    bathrooms = rand(1..3)

    property_rows << {
      title: "#{bedrooms} quartos #{community_names.sample} #{neighborhood.name}",
      description: "Apartamento com #{bedrooms} quartos e #{bathrooms} banheiros, area de #{rand(40..300)}m2.",
      price: rand(150_000..1_500_000),
      status: statuses.sample,
      bedrooms: bedrooms,
      bathrooms: bathrooms,
      area: rand(40..300),
      address: street_addresses.sample,
      latitude: latitudes.sample,
      longitude: longitudes.sample,
      owner_id: owner.id,
      neighborhood_id: neighborhood.id,
      tenant_id: 1,
      created_at: Time.current,
      updated_at: Time.current
    }
  end

  inserted = Property.insert_all!(property_rows, returning: [:id])
  property_ids = inserted.to_a.map { |r| r["id"] || r[:id] }

  photo_rows = []
  feature_rows = []

  property_ids.each do |pid|
    rand(2..5).times do |pos|
      photo_rows << {
        property_id: pid,
        url: "https://images.unsplash.com/photo-#{SecureRandom.hex(8)}?w=800",
        caption: %w[Fachada Sala Quarto Cozinha Banheiro Varanda].sample,
        position: pos,
        created_at: Time.current,
        updated_at: Time.current
      }
    end

    features_pool.sample(rand(3..8)).each do |f|
      feature_rows << {
        property_id: pid,
        name: f[:name],
        value: f[:values].sample,
        created_at: Time.current,
        updated_at: Time.current
      }
    end
  end

  PropertyPhoto.insert_all!(photo_rows) unless photo_rows.empty?
  PropertyFeature.insert_all!(feature_rows) unless feature_rows.empty?
end

puts "  Done!"
