require 'van/units_currency'

testcase "Van::Units currency" do

  include Van::Units

  Table = Van::Units::Converter::ExchangeRate::Table

  setup do
    Table.rates = { :usd => 1.0, :eur => 1.25, :gbp => 1.5 }
  end

  test "converting with the rates given" do
    10.eur.to(usd).assert == 12.5.usd
    10.usd.to(eur).assert == 8.eur
  end

  test "adding currencies" do
    (3.gbp + 2.usd).assert == 6.5.usd
  end

  test "currencies combine with other units" do
    (100.usd/hr * 8.hr).assert == 800.usd
  end

  test "new rates take effect" do
    Table.rates = { :usd => 1.0, :eur => 2.0 }
    10.eur.to(usd).assert == 20.usd
  end

  test "a currency with no rate cannot be converted" do
    TypeError.assert.raised? { 1.try.to(usd) }
  end

  test "money is not length" do
    TypeError.assert.raised? { 1.usd.to(m) }
  end

  test "the cex converter has the rates of 2005" do
    r = 1.usd(:cex).to(twd(:cex))
    r.unit.assert == twd(:cex)
    assert_close 33.709.to_value(twd(:cex)), r, 1e-4
  end

end
