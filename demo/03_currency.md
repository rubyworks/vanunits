# Currency

Currencies are units too. They are loaded separately.

    require 'van/units_currency'

    include Van::Units

Exchange rates change, so the program supplies them. Each rate is the
value of one unit of the currency in a base currency of your choosing.

    Table = Van::Units::Converter::ExchangeRate::Table

    Table.rates = { :usd => 1.0, :eur => 1.25, :gbp => 1.5 }

With rates in place currencies convert like any other unit.

    10.eur.to(usd).assert == 12.5.usd

    (3.gbp + 2.usd).assert == 6.5.usd

And they combine with other units.

    wage = 100.usd / hr

    (wage * 8.hr).assert == 800.usd

A currency with no rate cannot be converted.

    TypeError.assert.raised? do
      1.jpy.to(usd)
    end
