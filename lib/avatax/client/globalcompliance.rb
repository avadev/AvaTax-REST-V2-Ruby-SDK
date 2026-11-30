module AvaTax
  class Client
    module GlobalCompliance 


      # Retrieve a single tax region from the AvaTaxGlobal database.
      #
      # This API is restricted to compliance, tech support, and firm-level users. Data is sourced from the AvaTaxGlobal database.
      #
      # ### Security Policies
      #
      # * This API depends on the following active services:*Returns* (at least one of): Mrs, MRSComplianceManager, AvaTaxCsp.*Firm Managed* (for accounts managed by a firm): ARA, ARAManaged.
      # Swagger Name: AvaTaxClient	  
      # @param id [Integer] The ID of the tax region to retrieve.
      # @return [Object]
      def get_global_tax_region(id)        path = "/api/v2/compliance/global/taxregions/#{id}"
        get(path, {}, AvaTax::VERSION)      end

      # Retrieve StateConfig information from the AvaTaxGlobal database.
      #
      # This API is restricted to compliance, tech support, and firm-level users. Data is sourced from the AvaTaxGlobal database.
      #
      # ### Security Policies
      #
      # * This API depends on the following active services:*Returns* (at least one of): Mrs, MRSComplianceManager, AvaTaxCsp.*Firm Managed* (for accounts managed by a firm): ARA, ARAManaged.
      # Swagger Name: AvaTaxClient	  
      # @param filter [String] A filter statement to identify specific records to retrieve. For more information on filtering, see [Filtering in REST](http://developer.avalara.com/avatax/filtering-in-rest/).<br />*Not filterable:* endDate, hasBoundary, createDate
      # @param top [Integer] If nonzero, return no more than this number of results. Used with `$skip` to provide pagination for large datasets. Unless otherwise specified, the maximum number of records that can be returned from an API call is 1,000 records.
      # @param skip [Integer] If nonzero, skip this number of results before returning data. Used with `$top` to provide pagination for large datasets.
      # @param orderBy [String] A comma separated list of sort statements in the format `(fieldname) [ASC|DESC]`, for example `id ASC`.
      # @return [FetchResult]
      def query_global_state_config(options={})        path = "/api/v2/compliance/global/stateconfig"
        get(path, options, AvaTax::VERSION)      end

      # Retrieve all tax rates from the AvaTaxGlobal database.
      #
      # This API is restricted to compliance, tech support, and firm-level users. Data is sourced from the AvaTaxGlobal database.
      #
      # ### Security Policies
      #
      # * This API depends on the following active services:*Returns* (at least one of): Mrs, MRSComplianceManager, AvaTaxCsp.*Firm Managed* (for accounts managed by a firm): ARA, ARAManaged.
      # Swagger Name: AvaTaxClient	  
      # @param filter [String] A filter statement to identify specific records to retrieve. For more information on filtering, see [Filtering in REST](http://developer.avalara.com/avatax/filtering-in-rest/).<br />*Not filterable:* createDate, source, currencyCode, uomId
      # @param top [Integer] If nonzero, return no more than this number of results. Used with `$skip` to provide pagination for large datasets. Unless otherwise specified, the maximum number of records that can be returned from an API call is 1,000 records.
      # @param skip [Integer] If nonzero, skip this number of results before returning data. Used with `$top` to provide pagination for large datasets.
      # @param orderBy [String] A comma separated list of sort statements in the format `(fieldname) [ASC|DESC]`, for example `id ASC`.
      # @return [FetchResult]
      def query_global_tax_rates(options={})        path = "/api/v2/compliance/global/taxrates"
        get(path, options, AvaTax::VERSION)      end

      # Retrieve all tax region jurisdictions from the AvaTaxGlobal database.
      #
      # This API is restricted to compliance, tech support, and firm-level users. Data is sourced from the AvaTaxGlobal database.
      #
      # ### Security Policies
      #
      # * This API depends on the following active services:*Returns* (at least one of): Mrs, MRSComplianceManager, AvaTaxCsp.*Firm Managed* (for accounts managed by a firm): ARA, ARAManaged.
      # Swagger Name: AvaTaxClient	  
      # @param filter [String] A filter statement to identify specific records to retrieve. For more information on filtering, see [Filtering in REST](http://developer.avalara.com/avatax/filtering-in-rest/).<br />*Not filterable:* createDate
      # @param top [Integer] If nonzero, return no more than this number of results. Used with `$skip` to provide pagination for large datasets. Unless otherwise specified, the maximum number of records that can be returned from an API call is 1,000 records.
      # @param skip [Integer] If nonzero, skip this number of results before returning data. Used with `$top` to provide pagination for large datasets.
      # @param orderBy [String] A comma separated list of sort statements in the format `(fieldname) [ASC|DESC]`, for example `id ASC`.
      # @return [FetchResult]
      def query_global_tax_region_jurisdictions(options={})        path = "/api/v2/compliance/global/taxregionjurisdictions"
        get(path, options, AvaTax::VERSION)      end

      # Retrieve all tax regions from the AvaTaxGlobal database.
      #
      # This API is restricted to compliance, tech support, and firm-level users. Data is sourced from the AvaTaxGlobal database.
      #
      # ### Security Policies
      #
      # * This API depends on the following active services:*Returns* (at least one of): Mrs, MRSComplianceManager, AvaTaxCsp.*Firm Managed* (for accounts managed by a firm): ARA, ARAManaged.
      # Swagger Name: AvaTaxClient	  
      # @param filter [String] A filter statement to identify specific records to retrieve. For more information on filtering, see [Filtering in REST](http://developer.avalara.com/avatax/filtering-in-rest/).<br />*Not filterable:* county, city, taxRegionSignatureCode, effDate, endDate, createDate, jurisdictions
      # @param include [String] A comma separated list of objects to fetch underneath this tax region. Supports "Jurisdictions".
      # @param top [Integer] If nonzero, return no more than this number of results. Used with `$skip` to provide pagination for large datasets. Unless otherwise specified, the maximum number of records that can be returned from an API call is 1,000 records.
      # @param skip [Integer] If nonzero, skip this number of results before returning data. Used with `$top` to provide pagination for large datasets.
      # @param orderBy [String] A comma separated list of sort statements in the format `(fieldname) [ASC|DESC]`, for example `id ASC`.
      # @return [FetchResult]
      def query_global_tax_regions(options={})        path = "/api/v2/compliance/global/taxregions"
        get(path, options, AvaTax::VERSION)      end
    end
  end
end