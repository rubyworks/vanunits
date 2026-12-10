require 'van/units/constants'

testcase Van::Units::Constants do

  include Van::Units

  MKS = Van::Units::Constants::MKS
  CGS = Van::Units::Constants::CGS

  test "constants carry their units" do
    MKS::SPEED_OF_LIGHT.assert == 2.99792458e8.to_value(m/s)
    MKS::GRAVITATIONAL_CONSTANT.unit.assert == m**3 / (kg * s**2)
    MKS::VACUUM_PERMITTIVITY.unit.assert == self.A**2 * s**4 / (kg * m**3)
  end

  test "the mks and cgs constants agree" do
    names = MKS.constants(false) & CGS.constants(false)
    names.size.assert > 90
    names.each do |name|
      mks, cgs = MKS.const_get(name), CGS.const_get(name)
      difference = (mks - cgs).value.abs
      assert(difference <= mks.to(cgs.unit).value.abs * 1e-6, "#{name}: #{mks} is not #{cgs}")
    end
  end

  test "the plain numbers are there without units" do
    Math::Constants::MKS::SPEED_OF_LIGHT.assert == 2.99792458e8
    Math::Constants::Natural::AVOGADRO.assert == 6.02214199e23
  end

  test "constants as units" do
    assert_close 299792.458.to_value(km/s), 1.c.to(km/s)
    assert_close 745.7.W, 1.horsepower.to(self.W)
  end

end
