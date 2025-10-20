

User.create!(
    email:"aziz@admin.com",
    password:"azizadmin",
    password_confirmation: "azizadmin",
    # nom:"Seck",
    # prenom:"Abdou Aziz",
    # roles: "site_admin",
)
puts "1 User Admin created"


# Zone
#Country

Country.create(
    name:"SENEGAL"
)
#END ZONE COUNTRY

#REGION

Region.create!(
    country_id: Country.first.id,
    name:"DAKAR"
)

Region.create!(
    country_id: Country.first.id,
    name:"THIES"
)

Region.create!(
    country_id: Country.first.id,
    name:"ZIGUINCHOR"
)

Region.create!(
    country_id: Country.first.id,
    name:"DIOURBEL"
)

Region.create!(
    country_id: Country.first.id,
    name:"SAINT-LOUIS"
)

Region.create!(
    country_id: Country.first.id,
    name:"TAMBACOUNDA"
)

Region.create!(
    country_id: Country.first.id,
    name:"KAOLACK"
)

Region.create!(
    country_id: Country.first.id,
    name:"LOUGA"
)

Region.create!(
    country_id: Country.first.id,
    name:"FATICK"
)

Region.create!(
    country_id: Country.first.id,
    name:"KOLDA"
)

Region.create!(
    country_id: Country.first.id,
    name:"MATAM"
)

Region.create!(
    country_id: Country.first.id,
    name:"KAFFRINE"
)

Region.create!(
    country_id: Country.first.id,
    name:"KEDOUGOU"
)

Region.create!(
    country_id: Country.first.id,
    name:"SEDHIOU"
)
puts "14 Regions created"

#END ZONE REGION

#DEPARTEMENT
Departement.create(
    region_id: Region.first.id,
    name:"DAKAR",
)
puts "1 Departement created"
#END ZONE DEPARTEMENT

# DOMAINES
Domaine.create!(
    name:"Batiment",
)
Domaine.create!(
    name:"Automobile",
)
puts "#{Domaine.count} Domaines created"
#END DOMAINES

# METIERS
Metier.create!(
    name:"Electricien",
)
Metier.create!(
    name:"Plombier",
)
Metier.create!(
    name:"Frigoriste",
)
Metier.create!(
    name:"Maçon",
)
Metier.create!(
    name:"Peintre",
)
Metier.create!(
    name:"Carreleur"  ,
)
Metier.create!(
    name:"Menuisier"  ,
)
Metier.create!(
    name:"Marbrier" ,
)
puts "#{Metier.count} Metiers created"

# END METIERS

# OUVRIERS
Ouvrier.create!(
    nom: "SECK",
    prenom: "Abdou Aziz",
    telephone: "778888888",
    domaine_id: Domaine.first.id,
    metier_id: Metier.first.id,
    departement_id: Departement.first.id,
    region_id: Region.first.id,
    adresse: "Dakar",
    telephone2: "778888888",
    photo: "ouvrier.png",
    photocni: "photocni.png",
    numerocni: "123456789",
    user_id: User.first.id
)
puts "1 Ouvrier created"
# END OUVRIERS