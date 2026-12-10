require 'van/units/base'

module Van
module Units

  class CurrencyLoader < Loader
    THREAD_REFERENCE = 'Units::ce_service'.to_sym

    handles 'ce_service', 'currency_unit'

    def ce_service(converter, name, &blk)
      old_service = Thread.current[THREAD_REFERENCE]
      Thread.current[THREAD_REFERENCE] = Units::Converter::ExchangeRate.const_get(name)
      yield
    ensure
      Thread.current[THREAD_REFERENCE] = old_service
    end

    def currency_unit(converter, name)
      service = Thread.current[THREAD_REFERENCE] || Units::Config::DEFAULT_CURRENCY_SERVICE
      converter.send(:register_unit, name) { service.create_conversion(name, converter) }
    end
  end

  class Converter

    # Encapsulates a service for retrieving exchange rates.
    # This is used by Converter.register_currency.
    # An instance of this class behaves like a Numeric when used
    # in calculations. This class is used to look up exchange rates
    # lazily.
    #
    # This class is not supposed to be instantiated by itself. Instead a
    # subclass should be created that defines the method +get_rate+.
    # The subclasses provided are Table, which uses rates the program
    # supplies, and CachedXMethods, a fixed table of rates from 2005.
    #
    # To be found by +ce_service+ in the data files, exchange services
    # should be located under Units::Converter::ExchangeRate.
    class ExchangeRate

      def self.create_conversion(curr, converter) # :nodoc:
        {:unit => Units::Unit.new({'--base-currency--'.to_sym => 1}, converter), :multiplier => self.new(curr)}
      end

      def initialize(curr) # :nodoc:
        @curr = curr
      end

      # This method should be overridden in subclasses to return the
      # exchange rate represented by this object. The unit in question
      # is available as a String in the instance variable <code>@curr</code>.
      # The rate should be calculated against an arbitrary but fixed base currency.
      # The rate should be such that the following would be true
      #   1 * curr = rate * base_curr
      # This function should return +nil+ if the currency is not supported by this
      # retrieval service. It should <em>not</em> raise an exception.
      def get_rate
        raise NoMethodError, "undefined method `get_rate' for #{to_s}:#{self.class}"
      end

      def value # :nodoc:
        @value ||= get_rate or raise TypeError, "currency not supported by current service: #{@curr.to_s.dump}"
      end

      def coerce(other) # :nodoc:
        [other, value]
      end

      def *(other) # :nodoc:
        value * other
      end

      def /(other) # :nodoc:
        value / other
      end

      def +(other) # :nodoc:
        value + other
      end

      def -(other) # :nodoc:
        value - other
      end

      def **(other) # :nodoc:
        value ** other
      end

      # Exchange rates supplied by the program. Each rate is the value of
      # one unit of the currency in a base currency of your choosing.
      #
      #   Table = Van::Units::Converter::ExchangeRate::Table
      #   Table.rates = { :usd => 1.0, :eur => 1.25, :gbp => 1.5 }
      #
      #   10.eur.to(usd)  #=> 12.5 usd
      #
      # Rates are read each time they are used, so they can be replaced
      # while the program runs.
      class Table < ExchangeRate

        class << self
          # Sets the rates, a Hash of currency code to rate.
          def rates=(rates)
            @rates = {}
            rates.each { |code, rate| @rates[code.to_s.downcase] = rate }
          end

          # The rates, a Hash of lower case currency code to rate.
          def rates
            @rates ||= {}
          end
        end

        def get_rate
          self.class.rates[@curr.to_s]
        end

        # Not cached, so new rates take effect.
        def value # :nodoc:
          get_rate or raise TypeError, "no exchange rate given for currency: #{@curr.to_s.dump}"
        end

      end

      # The rates the XMethods exchange rate service gave in 2005. The
      # service itself is gone. These are of historical interest only, and
      # are kept so the +cex+ converter can be tried without supplying rates.
      class CachedXMethods < ExchangeRate

        # This is the only method that a subclass of ExchangeRate
        # needs to implement. This is a good example to follow.
        def get_rate
          data[@curr]
        end

        private

        def data
          @@data ||= eval(File.read(File.join(Units::Config::CONFIGDIR, 'xmethods', 'cached.rb')))
        end

      end #class CachedXMethods
    end

  end

  # Contains some configuration related constants
  module Config
    # The standard service used for looking up currency exchange rates
    DEFAULT_CURRENCY_SERVICE = Units::Converter::ExchangeRate::Table
  end

end
end
