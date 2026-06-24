class PropertySerializer
  def self.list(properties)
    properties.map do |p|
      {
        id: p.id,
        title: p.title,
        price: p.price.to_f,
        status: p.status,
        bedrooms: p.bedrooms,
        bathrooms: p.bathrooms,
        area: p.area,
        address: p.address,
        neighborhood: {
          name: p.neighborhood.name,
          city: p.neighborhood.city
        },
        owner: {
          id: p.owner.id,
          name: p.owner.name
        },
        main_photo: p.property_photos.first&.url,
        features: p.property_features.first(3).map(&:name),
        created_at: p.created_at.iso8601
      }
    end
  end

  def self.detail(property)
    p = property
    {
      id: p.id,
      title: p.title,
      description: p.description,
      price: p.price.to_f,
      status: p.status,
      bedrooms: p.bedrooms,
      bathrooms: p.bathrooms,
      area: p.area,
      address: p.address,
      latitude: p.latitude.to_f,
      longitude: p.longitude.to_f,
      neighborhood: {
        name: p.neighborhood.name,
        city: p.neighborhood.city,
        state: p.neighborhood.state
      },
      owner: {
        id: p.owner.id,
        name: p.owner.name,
        email: p.owner.email,
        phone: p.owner.phone
      },
      photos: p.property_photos.map do |ph|
        { id: ph.id, url: ph.url, caption: ph.caption }
      end,
      features: p.property_features.map do |f|
        { name: f.name, value: f.value }
      end,
      created_at: p.created_at.iso8601,
      updated_at: p.updated_at.iso8601
    }
  end
end
