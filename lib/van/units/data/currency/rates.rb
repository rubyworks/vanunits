# Currencies at rates the program supplies.
# See Van::Units::Converter::ExchangeRate::Table.

converter 'currency' do
  ce_service 'Table' do
    load 'currency/base.rb'
  end
end
