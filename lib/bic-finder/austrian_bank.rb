require 'open-uri'
require 'csv'

module BicFinder
  class AustrianBank < Bank
    REMOTE_SOURCE_URI = URI.parse('https://www.oenb.at/docroot/downloads_observ/sepa-zv-vz_gesamt.csv').freeze
    SOURCE_CHECKSUM = '4a49b77917edd955b72fd1c905a0a35f'.freeze
    CSV_OPTIONS = { col_sep: ';', headers: true }.freeze
    HEADER_LINES = 5

    # Updates or creates a locally cached CSV file with all Austrian IBAN
    # mappings by downloading the CSV file from the Nationalbank's website.
    def self.update
      io = URI.open(REMOTE_SOURCE_URI, 'rb')
      File.open(data_file, 'w') do |file|
        file.write(io.read.force_encoding('iso-8859-1').encode('utf-8'))
      end
      io.close
    end

    # Finds the bank's BIC and multi-lingual name in the locally
    # cached CSV file from the provided bank code.
    def self.find_in_country(bank_code)
      File.open(data_file, 'r:utf-8') do |file|
        HEADER_LINES.times { file.gets }
        CSV.new(file, **CSV_OPTIONS).each do |row|
          next if bank_code != row['Bankleitzahl'].to_s

          bic = row['SWIFT-Code']
          name = row['Bankenname']
          names = { de: name }
          return new(bic, names)
        end
      end
      nil
    end

    def self.data_file
      File.join(BicFinder.configuration.cache_dir, 'at.csv')
    end
  end
end
