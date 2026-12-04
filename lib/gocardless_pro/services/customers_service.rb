require_relative './base_service'

# encoding: utf-8
#
# This client is automatically generated from a template and JSON schema definition.
# See https://github.com/gocardless/gocardless-pro-ruby#contributing before editing.
#

module GoCardlessPro
  module Services
    # Service for making requests to the Customer endpoints
    class CustomersService < BaseService
      # Creates a new customer object.
      # Example URL: /customers
      # @param options [Hash] parameters as a hash, under a params key.
      def create(options = {})
        path = '/customers'

        params = options.delete(:params) || {}
        options[:params] = {}
        options[:params][envelope_key] = params

        options[:retry_failures] = true

        begin
          response = make_request(:post, path, options)

          # Response doesn't raise any errors until #body is called
          response.tap(&:body)
        rescue InvalidStateError => e
          if e.idempotent_creation_conflict?
            case @api_service.on_idempotency_conflict
            when :raise
              raise IdempotencyConflict.new(e.error)
            when :fetch
              return get(e.conflicting_resource_id)
            end
          end

          raise e
        end

        return if response.body.nil?

        Resources::Customer.new(unenvelope_body(response.body), response)
      end

      # Returns a cursor-paginated
      # (https://docs.gocardless.com/docs/api-reference/data-conventions#cursor-pagination)
      # list of your customers.
      # Example URL: /customers
      # @param options [Hash] parameters as a hash, under a params key.
      def list(options = {})
        path = '/customers'

        options[:retry_failures] = true

        response = make_request(:get, path, options)

        ListResponse.new(
          response: response,
          unenveloped_body: unenvelope_body(response.body),
          resource_class: Resources::Customer
        )
      end

      # Get a lazily enumerated list of all the items returned. This is similar to the `list` method but will paginate for you automatically.
      #
      # @param options [Hash] parameters as a hash. If the request is a GET, these will be converted to query parameters.
      # Otherwise they will be the body of the request.
      def all(options = {})
        Paginator.new(
          service: self,
          options: options
        ).enumerator
      end

      # Retrieves the details of an existing customer.
      # Example URL: /customers/:identity
      #
      # @param identity       # Unique identifier, beginning with "CU".
      # @param options [Hash] parameters as a hash, under a params key.
      def get(identity, options = {})
        path = sub_url('/customers/:identity', {
                         'identity' => identity,
                       })

        options[:retry_failures] = true

        response = make_request(:get, path, options)

        return if response.body.nil?

        Resources::Customer.new(unenvelope_body(response.body), response)
      end

      # Updates a customer object. Supports all of the fields supported when creating
      # a customer.
      # Example URL: /customers/:identity
      #
      # @param identity       # Unique identifier, beginning with "CU".
      # @param options [Hash] parameters as a hash, under a params key.
      def update(identity, options = {})
        path = sub_url('/customers/:identity', {
                         'identity' => identity,
                       })

        params = options.delete(:params) || {}
        options[:params] = {}
        options[:params][envelope_key] = params

        options[:retry_failures] = true

        response = make_request(:put, path, options)

        return if response.body.nil?

        Resources::Customer.new(unenvelope_body(response.body), response)
      end

      # Removed customers will not appear in search results or lists of customers (in
      # our API
      # or exports), and it will not be possible to load an individually removed
      # customer by
      # ID.
      #
      # The action of removing a customer cannot be reversed, so please use with care.
      # Example URL: /customers/:identity
      #
      # @param identity       # Unique identifier, beginning with "CU".
      # @param options [Hash] parameters as a hash, under a params key.
      def remove(identity, options = {})
        path = sub_url('/customers/:identity', {
                         'identity' => identity,
                       })

        options[:retry_failures] = false

        response = make_request(:delete, path, options)

        return if response.body.nil?

        Resources::Customer.new(unenvelope_body(response.body), response)
      end

      # Submits the date of birth of a customer, in response to a
      # `request_for_information_required`
      # event. Only available to organisations enabled for this by GoCardless, and
      # only with an API key.
      # Returns the customer. Submitting again when a date of birth is already held
      # for the
      # customer also returns 200 and changes nothing, so the event can be handled
      # idempotently.
      #
      # This fails with:
      #
      # -
      # `date_of_birth_not_requested` if no date of birth has been requested for the
      # customer, or
      # the organisation is not enabled.
      # -
      # `date_of_birth_request_closed` if the request has finished (answered, expired
      # or cancelled).
      # -
      # `validation_failed` if the date is in the future or before 1900-01-01.
      # -
      # an `invalid_api_usage` error (422) on `date_of_birth` if the date is not a
      # valid ISO 8601
      # calendar date (YYYY-MM-DD).
      # -
      # an `invalid_api_usage` error (400, invalid document structure) if the request
      # contains any
      # field other than `date_of_birth`.
      # Example URL: /customers/:identity/date_of_birth
      #
      # @param identity       # Unique identifier, beginning with "CU".
      # @param options [Hash] parameters as a hash, under a params key.
      def submit_date_of_birth(identity, options = {})
        path = sub_url('/customers/:identity/date_of_birth', {
                         'identity' => identity,
                       })

        params = options.delete(:params) || {}
        options[:params] = {}
        options[:params]['data'] = params

        options[:retry_failures] = false

        begin
          response = make_request(:post, path, options)

          # Response doesn't raise any errors until #body is called
          response.tap(&:body)
        rescue InvalidStateError => e
          if e.idempotent_creation_conflict?
            case @api_service.on_idempotency_conflict
            when :raise
              raise IdempotencyConflict.new(e.error)
            when :fetch
              return get(e.conflicting_resource_id)
            end
          end

          raise e
        end

        return if response.body.nil?

        Resources::Customer.new(unenvelope_body(response.body), response)
      end

      private

      # Unenvelope the response of the body using the service's `envelope_key`
      #
      # @param body [Hash]
      def unenvelope_body(body)
        if body.key?(envelope_key)
          body[envelope_key]
        elsif body.key?('data')
          body['data']
        else
          body
        end
      end

      # return the key which API responses will envelope data under
      def envelope_key
        'customers'
      end
    end
  end
end
