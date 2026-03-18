class Package < ApplicationRecord
  validates :width, :height, :length, :mass, presence: true,
            numericality: { greater_than: 0 }
  validates :stack, presence: true, inclusion: { in: %w[STANDARD SPECIAL REJECTED] }

  before_validation :assign_stack, on: :create

  private

  def assign_stack
    return unless width && height && length && mass

    self.stack = PackageSorter.sort(width, height, length, mass)
  end
end
