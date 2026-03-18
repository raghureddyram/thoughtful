class PackageSorter
  VOLUME_THRESHOLD = 1_000_000
  DIMENSION_THRESHOLD = 150
  MASS_THRESHOLD = 20

  def self.sort(width, height, length, mass)
    validate_numericality(width, height, length, mass)
    bulky = bulky?(width, height, length)
    heavy = mass >= MASS_THRESHOLD

    if bulky && heavy
      "REJECTED"
    elsif bulky || heavy
      "SPECIAL"
    else
      "STANDARD"
    end
  end

  private

  def self.bulky?(width, height, length)
    volume = width * height * length
    volume >= VOLUME_THRESHOLD ||
      [width, height, length].any? { |d| d >= DIMENSION_THRESHOLD }
  end

  def self.validate_numericality(width, height, length, mass)
    errors = []
    if width < 0
      errors << "width: #{width} must be greater than or equal to 0"
    end
    if height < 0
      errors << "height: #{height} must be greater than or equal to 0"
    end
    if length < 0
      errors <<  "length: #{length} must be greater than or equal to 0"
    end
    if mass < 0
      errors << "mass: #{mass} must be greater than or equal to 0"
    end
    raise StandardError, errors.join(", ") unless errors.empty?
  end

end
