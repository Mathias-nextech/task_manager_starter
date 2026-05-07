class Task < ApplicationRecord
  # TODO EXO-01 : Ajoute l'association belongs_to vers Project
  # TODO EXO-01 : Ajoute une validation presence: true sur :title
  # TODO EXO-01 : Ajoute une validation inclusion sur :status avec les valeurs %w[pending in_progress done]
end
