class Package < ApplicationRecord
  validates :width, :height, :length, :mass, presence: true

  validates :stack, presence: true, inclusion: { in: %w[STANDARD SPECIAL REJECTED] }

  before_validation :assign_stack, on: :create

  validate :numericality_check

  private

  def assign_stack
    # raise error here with validation
    return unless width && height && length && mass
    numericality_check

    self.stack = PackageSorter.sort(width, height, length, mass)
  end

  def numericality_check
    if width && width < 0
      errors.add(:width, "must be greater than or equal to 0")
    end

    if height && height < 0
      errors.add(:height, "must be greater than or equal to 0")
    end

    if length && length < 0
      errors.add(:length, "must be greater than or equal to 0")
    end

    if mass && mass < 0
      errors.add(:mass, "must be greater than or equal to 0")
    end
  end
end


# ensure numericality validation fails if less than 0, and return appropriate error