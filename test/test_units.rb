# Many of these cases, and the notes signed PETER, are Peter Vanbroekhoven's
# own, from the original test file. His notes answer assertions that Trans
# first wrote down wrong; the wrong ones are kept beside them, commented out,
# because the answers explain how the system is meant to work.

testcase Van::Units do

  include Van::Units

  test "bits and bytes" do
    (1.bit/s + 8.bytes/s).assert == 65.bit/s
    (1.bit/s).to(byte/s).assert == 0.125.byte/s
    # PETER : Why 0?
    # assert_equal( 0, ((1.bit/s).to(byte/s)) )
  end

  test "miles to feet" do
    assert_close 5280.feet, 1.mile.to(feet)
  end

  test "acre to yards squared" do
    1.acre.to(yd**2).assert == 4840.sq_yd
    # PETER : This obviously fails because yards and square yards are not the same.
    # assert_equal( 4840.yd,  1.acre.to(yd**2) )
  end

  test "gallon to liter" do
    assert_close 3.785411784.L, 1.gallon.to(self.L)
    # PETER : A gallon expressed in liters is not a liter.
    # assert_equal( 1.L, 1.gallon.to(L) )
  end

  test "lb to kg" do
    1.lb.to(kg).assert == 0.45359237.kg
  end

  test "m s to m s" do
    1.m.s.to(m.s).assert == 1.m.s
  end

  test "sq_mi to km squared" do
    assert_close 2.589988110336.to_value(km**2), 1.sq_mi.to(km**2)
    # PETER : See comment in the bandwidth test.
    # assert_equal( 1.to(km**2), 1.sq_mi.to(km**2) )
  end

  test "mile to km" do
    assert_close 1.609344.km, 1.mile.to(km)
    # PETER : These are floats, they don't compare.
    # assert_equal( 1.609344.km, 1.mile.to(km) )
  end

  test "with_unit_converter uk" do
    with_unit_converter(:uk) {
      1.cwt.to(lb).assert == 112.lb
    }
    1.cwt(:uk).to(lb(:uk)).assert == 112.lb(:uk)
    # PETER : That would be a very small hundredweight
    # assert_equal( 1.lb(:uk), 1.cwt(:uk).to(lb(:uk)) )
  end

  test "with_unit_converter us" do
    with_unit_converter(:us) {
      1.cwt.to(lb).assert == 100.lb
    }
    1.cwt(:us).to(lb(:us)).assert == 100.lb(:us)
    # PETER : That would be a very small hundredweight
    # assert_equal( 1.lb(:us), 1.cwt(:us).to(lb(:us)) )
  end

  test "a converter gives its units" do
    Van::Units::Converter.current.lb.assert == lb
    # PETER : compares values and units again.
    # assert_equal( 1.lb, Converter.current.lb )
  end

  test "hundredweights, uk and us" do
    1.cwt(:uk).to(cwt(:us)).assert == 1.12.cwt(:us)
    1.12.cwt(:us).to(cwt(:uk)).assert == 1.cwt(:uk)
  end

  test "hundredweights within a converter" do
    with_unit_converter(:uk) {
      1.cwt.to(cwt(:us)).assert == 1.cwt
      1.cwt(:us).to(cwt).assert == 1.cwt(:us)
      # PETER : This is not correct. The conversion does
      #   not change the magnitude of the thing, i.e.,
      #   something that weighs a hundredweight UK style does
      #   not weigh a hundredweight US style even when its
      #   weight us expressed in US style hundredweights
      #   (if that makes sense.)
      #   Also, this converter has no effect because the
      #   converter is specified everywhere. So it is really
      #   the same as the above.
      # assert_equal( 1.cwt(:us), 1.cwt(:uk).to(cwt(:us)) )
      # assert_equal( 1.cwt(:uk), 1.cwt(:us).to(cwt(:uk)) )
    }
  end

  test "spaceship" do
    (1.m <=> 1.L).assert == nil
    # PETER : meter and liter are like apples and oranges.
    #   returns nil instead.
    # assert_equal( 0, (1.m <=> 1.L) )
    (1.m <=> 1.cm).assert == 1
  end

  test "bandwidth" do
    (1.MB / s).to(kB / s).assert == 1024.to_value(kB / s)
    with_unit_converter(:binary_iec_base) {
      (1.MB / s).to(kB / s).assert == 1000.to_value(kB / s)
    }
    # PETER : The #to method does conversion from one unit
    #   to another compatible unit. Although it could make
    #   sense to convert a unitless number to a unit
    #   that is essentially unitless too (like kB/MB), there
    #   are better ways to do the same, and the below still
    #   wouldn't work because 1 is unitless and 1.kB/s is not.
    #   I've added a to_value method for this.
    # assert_equal( 1.to(kB / s), ((1.MB / s).to(kB / s)) )
    # with_unit_converter(:binary_iec_base) {
    #   assert_equal( 1.to(kB / s), ((1.MB / s).to(kB / s)) )
    # }
  end

  test "String#to_unit" do
    "m / s".to_unit.assert == m/s
    # PETER : m/s and 1 m/s are not the same thing.
    # assert_equal( 1.to(m / s), "m / s".to_unit )
  end

  test "String#to_value" do
    "1 m / s".to_value.assert == 1.m/s
    # PETER : See remark in the bandwidth test.
    # assert_equal( 1.to(m / s), "1 m / s".to_value )
  end

  test "String#to_value with a converter name" do
    "5 cwt".to_value(:uk).to(lb(:uk)).assert == 560.lb(:uk)
  end

  test "simplify" do
    "1 m / cm".to_value.simplify.assert == 100.0
    1.km.simplify.assert == 1000.meters
    # PETER : Don't see how this could be zero. Don't know
    #   exactly what you want to test though...
    # assert_equal( 0, "1 m / cm L".to_value.simplify )
  end

  test "to_f of a value without units" do
    "1 m / cm".to_value.to_f.assert == 100.0
  end

  test "to_f and to_i refuse a value with units" do
    TypeError.assert.raised? { 5.m.to_f }
    TypeError.assert.raised? { 5.m.to_i }
  end

  test "converting to a unit given as a string" do
    1.m.to("cm").assert == 100.cm
  end

  test "adding a value given as a string" do
    (1.m + "5cm").assert == 105.cm
  end

  test "adding gives the smaller unit" do
    (1.m + 5.cm).assert == 1.05.m
    (1.m + 5.cm).unit.assert == cm
    (5.cm + 1.m).assert == 105.cm
    (5.ft + 6.in).assert == 66.in
  end

  test "subtracting" do
    (1.hr - 20.minutes).assert == 40.minutes
  end

  test "incompatible units do not add or convert" do
    TypeError.assert.raised? { 1.m + 1.s }
    TypeError.assert.raised? { 1.m.to(s) }
  end

  # PETER : This compares a value (quantity + unit) to a unit. This could
  #   be allowed by saying that the unit of meter and 1 meter is the
  #   same, but personally I'd like to keep the distinction.
  # def test_
  #   assert_equal( 101.cm, cm * m )
  # end

  test "values from strings keep their sign" do
    "-5mm".to_value.assert == -5.mm
    # PETER : -5mm is not the same as -5
    # assert_equal(-5, "-5mm".to_value )
  end

  test "abs" do
    "-5mm".to_value.abs.assert == 5.mm
    # PETER : 5mm is not the same as 5
    # assert_equal(5, "-5mm".to_value.abs )
  end

  test "multiplying and dividing make new units" do
    (2.m * 3.m).assert == 6.to_value(m**2)
    (10.m / 4.0.s).assert == 2.5.to_value(m/s)
    (2.m ** 2).assert == 4.to_value(m**2)
    (6.m / 2.m).assert == 3
  end

  test "derived units" do
    (1.kg * 9.8.m / s**2).to(self.N).assert == 9.8.N
    assert_close 3.6.MJ, (1.kW * 1.hr).to(self.MJ)
    assert_close 96.56064.to_value(km/hr), (60.mi/hr).to(km/hr)
  end

  test "si prefixes" do
    1.km.to(m).assert == 1000.m
    assert_close 1e15.m, 1.petameter.to(m)
    assert_close 1e15.m, 1.Pm.to(m)
    assert_close 0.1.nm, 1.angstrom.to(nm)
  end

  test "plural unit names" do
    2.gallons.to(pints).assert == 16.pints
    3.henries.assert == 3.henry
    1.week.to(hours).assert == 168.hours
  end

  test "comparing and sorting" do
    (1.m == 100.cm).assert == true
    [3.m, 1.km, 20.cm].sort.assert == [20.cm, 3.m, 1.km]
    [3.m, 1.km].max.assert == 1.km
  end

  test "rounding keeps the unit" do
    7.5.km.round.assert == 8.km
    7.5.km.floor.assert == 7.km
  end

  test "divmod and modulo" do
    10.m.divmod(3.m).assert == [3, 1.m]
    (10.m % 3.m).assert == 1.m
  end

  test "a name that is no unit is still an error at the caller" do
    NoMethodError.assert.raised? { 1.frobnicates }
    begin
      1.frobnicates
    rescue NoMethodError => error
      error.backtrace.first.assert.start_with?(__FILE__)
    end
  end

  test "numbers answer respond_to? for units" do
    1.assert.respond_to?(:km)
    1.refute.respond_to?(:frobnicates)
  end

end
