class PackageSorter
  VOLUME_THRESHOLD = 1_000_000
  DIMENSION_THRESHOLD = 150
  MASS_THRESHOLD = 20

  def self.sort(width, height, length, mass)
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

  def self.bulky?(width, height, length)
    volume = width * height * length
    volume >= VOLUME_THRESHOLD ||
      [width, height, length].any? { |d| d >= DIMENSION_THRESHOLD }
  end

  private_class_method :bulky?
end
