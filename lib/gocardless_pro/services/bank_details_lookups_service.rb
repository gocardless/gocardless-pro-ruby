require_relative './base_service'

# encoding: utf-8
#
# This client is automatically generated from a template and JSON schema definition.
# See https://github.com/gocardless/gocardless-pro-ruby#contributing before editing.
#

module GoCardlessPro
  module Services
    # Service for making requests to the BankDetailsLookup endpoints
    class BankDetailsLookupsService < BaseService
      # Performs a bank details lookup. As part of the lookup, a modulus check and
      # reachability check are performed.
      #
      # For UK (Bacs) and Eurozone (SEPA) bank accounts, where an account holder name
      # is provided
      # (and an account number, a sort code or an IBAN are already present), we run
      # Payer Name Verification
      # to check that the account holder name matches the bank account details held by
      # the relevant bank.
      # If there is no match, the endpoint will return a 422 - validation error on
      # account_holder_name:
      # "Account holder name does not match bank account details provided".
      #
      # Otherwise, the result is returned in `payer_name_verification_result`:
      #
      # - `full`: the name matches the name held by the bank.
      # - `close`: the name is a close but not exact match. Whether a name counts as
      # close is decided by the payer's bank, so it can vary from bank to bank.
      # - `cannot_perform_verification`: the check was attempted but could not be
      # completed, for example because the bank does not support it or did not respond
      # in time.
      # - `null`: no check was performed, because the scheme does not support Payer
      # Name Verification or no account holder name was provided.
      #
      # Sandbox: Payer Name Verification is simulated in sandbox rather than run
      # against the bank. To trigger each result, use the test bank details from the
      # testing instructions
      # (https://docs.gocardless.com/docs/developer-resources/scenario-simulators#payer-name-verification)
      # and set `account_holder_name` to `full match`, `close match`, `no match` or
      # `cannot perform verification` (not case sensitive). With any other name, no
      # check is performed.
      #
      # If your request returns an error
      # (https://docs.gocardless.com/docs/api-reference/responses-and-errors) or the
      # `available_debit_schemes`
      # attribute is an empty array, you will not be able to collect payments from the
      # specified bank account. GoCardless may be able to collect payments from an
      # account
      # even if no `bic` is returned.
      #
      # Bank account details may be supplied using local details
      # (https://docs.gocardless.com/docs/api-reference/local-bank-details) or an
      # IBAN.
      #
      # ACH scheme For compliance reasons, an extra validation step is done using
      # a third-party provider to make sure the customer's bank account can accept
      # Direct Debit. If a bank account is discovered to be closed or invalid, the
      # customer is requested to adjust the account number/routing number and
      # succeed in this check to continue with the flow.
      #
      # Note: Usage of this endpoint is monitored. If your organisation relies on
      # GoCardless for
      # modulus or reachability checking but not for payment collection, please get in
      # touch.
      # Example URL: /bank_details_lookups
      # @param options [Hash] parameters as a hash, under a params key.
      def create(options = {})
        path = '/bank_details_lookups'

        params = options.delete(:params) || {}
        options[:params] = {}
        options[:params][envelope_key] = params

        options[:retry_failures] = true

        response = make_request(:post, path, options)

        return if response.body.nil?

        Resources::BankDetailsLookup.new(unenvelope_body(response.body), response)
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
        'bank_details_lookups'
      end
    end
  end
end
