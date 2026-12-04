require_relative './base_service'

# encoding: utf-8
#
# This client is automatically generated from a template and JSON schema definition.
# See https://github.com/gocardless/gocardless-pro-ruby#contributing before editing.
#

module GoCardlessPro
  module Services
    # Service for making requests to the BillingRequest endpoints
    class BillingRequestsService < BaseService
      # Important: All properties associated with subscription_request and
      # instalment_schedule_request are only supported for ACH and PAD schemes.
      # Example URL: /billing_requests
      # @param options [Hash] parameters as a hash, under a params key.
      def create(options = {})
        path = '/billing_requests'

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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # If the billing request has a pending collect_customer_details
      # action, this endpoint can be used to collect the details in order to
      # complete it.
      #
      # The endpoint takes the same payload as Customers, but checks that the
      # customer fields are populated correctly for the billing request scheme.
      #
      # Whatever is provided to this endpoint is used to update the referenced
      # customer, and will take effect immediately after the request is
      # successful.
      # Example URL: /billing_requests/:identity/actions/collect_customer_details
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def collect_customer_details(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/collect_customer_details', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # If the billing request has a pending
      # collect_bank_account action, this endpoint can be
      # used to collect the details in order to complete it.
      #
      # The endpoint takes the same payload as Customer Bank Accounts, but check
      # the bank account is valid for the billing request scheme before creating
      # and attaching it.
      #
      # If the scheme is PayTo and the pay_id is available, this can be included in
      # the payload along with the
      # country_code.
      #
      # ACH scheme For compliance reasons, an extra validation step is done using
      # a third-party provider to make sure the customer's bank account can accept
      # Direct Debit. If a bank account is discovered to be closed or invalid, the
      # customer is requested to adjust the account number/routing number and
      # succeed in this check to continue with the flow.
      #
      # BACS and SEPA schemes Payer Name Verification
      # (https://hub.gocardless.com/s/article/Introduction-to-Payer-Name-Verification?language=en_GB)
      # checks that the account holder name matches the bank account number/IBAN held
      # by the relevant bank.
      #
      # - Bacs (UK): enabled by default. To opt out, contact support or your account
      # manager.
      # - SEPA (Eurozone): not enabled by default. To turn it on, contact support or
      # your account manager. Until then, the check runs in the background and never
      # affects the request.
      #
      # If there is no match, the endpoint will return a 422 - validation error on
      # account_holder_name:
      # "Account holder name does not match bank account details provided". A close
      # match, or a check that cannot be completed, does not block the request.
      # Whether a name counts as a close match is decided by the payer's bank, so it
      # can vary from bank to bank.
      #
      # Where a check was performed during the request, the result is returned in
      # `payer_name_verification_result` on `resources.customer_bank_account`, as
      # `full`, `close` or `cannot_perform_verification`. The field is omitted if no
      # check was performed.
      #
      # Sandbox: Payer Name Verification is simulated in sandbox rather than run
      # against the bank. To trigger each result, use the test bank details from the
      # testing instructions
      # (https://docs.gocardless.com/docs/developer-resources/scenario-simulators#payer-name-verification)
      # and set `account_holder_name` to `full match`, `close match`, `no match` or
      # `cannot perform verification` (not case sensitive). With any other name, no
      # check is performed.
      # Example URL: /billing_requests/:identity/actions/collect_bank_account
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def collect_bank_account(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/collect_bank_account', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # This is needed when you have a mandate request. As a scheme compliance rule we
      # are required to
      # allow the payer to crosscheck the details entered by them and confirm it.
      # Example URL: /billing_requests/:identity/actions/confirm_payer_details
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def confirm_payer_details(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/confirm_payer_details', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # If a billing request is ready to be fulfilled, call this endpoint to cause
      # it to fulfil, executing the payment.
      # Example URL: /billing_requests/:identity/actions/fulfil
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def fulfil(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/fulfil', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # Immediately cancels a billing request, causing all billing request flows
      # to expire.
      # Example URL: /billing_requests/:identity/actions/cancel
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def cancel(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/cancel', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # Returns a cursor-paginated
      # (https://docs.gocardless.com/docs/api-reference/data-conventions#cursor-pagination)
      # list of your billing requests.
      # Example URL: /billing_requests
      # @param options [Hash] parameters as a hash, under a params key.
      def list(options = {})
        path = '/billing_requests'

        options[:retry_failures] = true

        response = make_request(:get, path, options)

        ListResponse.new(
          response: response,
          unenveloped_body: unenvelope_body(response.body),
          resource_class: Resources::BillingRequest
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

      # Fetches a billing request
      # Example URL: /billing_requests/:identity
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def get(identity, options = {})
        path = sub_url('/billing_requests/:identity', {
                         'identity' => identity,
                       })

        options[:retry_failures] = true

        response = make_request(:get, path, options)

        return if response.body.nil?

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # Notifies the customer linked to the billing request, asking them to authorise
      # it.
      # Currently, the customer can only be notified by email.
      #
      # This endpoint is currently supported only for Pay by Bank Billing Requests.
      # Example URL: /billing_requests/:identity/actions/notify
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def notify(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/notify', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # Triggers a fallback from the open-banking flow to direct debit. Note, the
      # billing request must have fallback enabled.
      # Example URL: /billing_requests/:identity/actions/fallback
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def fallback(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/fallback', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # This will allow for the updating of the currency and subsequently the scheme
      # if
      # needed for a Billing Request. This will only be available for mandate only
      # flows
      # which do not have the lock_currency flag set to true on the Billing Request
      # Flow. It
      # will also not support any request which has a payments request.
      # Example URL: /billing_requests/:identity/actions/choose_currency
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def choose_currency(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/choose_currency', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
      end

      # Creates an Institution object and attaches it to the Billing Request
      # Example URL: /billing_requests/:identity/actions/select_institution
      #
      # @param identity       # Unique identifier, beginning with "BRQ".
      # @param options [Hash] parameters as a hash, under a params key.
      def select_institution(identity, options = {})
        path = sub_url('/billing_requests/:identity/actions/select_institution', {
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

        Resources::BillingRequest.new(unenvelope_body(response.body), response)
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
        'billing_requests'
      end
    end
  end
end
