class Metier < ApplicationRecord
    belongs_to :domaine
    has_many :ouvriers
    
end
