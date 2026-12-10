defmodule WiseHomex.StatementConfig do
  @moduledoc """
  Model for a StatementConfig
  """

  alias WiseHomex.DecimalType
  alias WiseHomex.QuantityType

  use WiseHomex.BaseModel

  embedded_schema do
    belongs_to :statement, WiseHomex.Statement

    belongs_to :electricity_settlement_key, WiseHomex.SettlementKey, type: :binary_id
    belongs_to :heat_settlement_key, WiseHomex.SettlementKey, type: :binary_id
    belongs_to :heat_transmission_key, WiseHomex.SettlementKey, type: :binary_id
    belongs_to :hot_water_settlement_key, WiseHomex.SettlementKey, type: :binary_id
    belongs_to :hot_water_transmission_key, WiseHomex.SettlementKey, type: :binary_id
    belongs_to :water_settlement_key, WiseHomex.SettlementKey, type: :binary_id

    field :use_external_system_numbers, :boolean
    field :company_number_length, :integer
    field :customer_reference, :string
    field :electricity_settlement_key_end_date, :date
    field :hca_ratio, DecimalType
    field :heat_hca_ratio, DecimalType
    field :heat_settlement_key_end_date, :date
    field :heat_settlement_key_apply_degree_days, :boolean
    field :heat_transmission_ratio, DecimalType
    field :hot_water_heat_ratio, DecimalType
    field :hot_water_settlement_key_end_date, :date
    field :hot_water_transmission_ratio, DecimalType
    field :household_number_length, :integer
    field :ignore_foreign_devices_hot_water, :boolean
    field :ignore_foreign_devices_cold_water, :boolean
    field :ignore_foreign_devices_heat_cost, :boolean
    field :ignore_foreign_devices_heat_energy, :boolean
    field :ignore_foreign_devices_electricity_energy, :boolean
    field :adjust_conversion_factor_for_active_devices, :boolean
    field :message_all, :string
    field :message_owed, :string
    field :message_reimbursement, :string
    field :apply_moving_fee, :boolean
    field :moving_fee_end_date, :date
    field :tenancy_moving_fee_price, QuantityType
    field :vacancy_moving_fee_price, QuantityType
    field :pdf_naming_scheme, :string
    field :property_number_length, :integer
    field :settlement_file, :string
    field :sorting, :string
    field :tenancy_number_length, :integer
    field :tenancy_pdf_type, :string
    field :water_settlement_key_end_date, :date
    field :treat_replaced_hcas_as_foreign, :boolean
    field :inform_admin_about_approval_via_email, :boolean
    field :language, :string
    field :vat_exempt_settlement, :string
    field :show_vat_exempt_label, :boolean
  end

  @doc """
  Available values for :language, which overrides the language of every tenancy statement PDF when set
  """
  def language_options(), do: ["da", "en"]

  @doc """
  Available values for :vat_exempt_settlement: whether VAT-exempt households are settled incl. or excl. VAT
  """
  def vat_exempt_settlement_options(), do: ["including_vat", "excluding_vat"]

  @doc """
  Available values for :pdf_naming_scheme
  """
  def pdf_naming_scheme_options(), do: ["wise_home", "unik"]

  @doc """
  Available values for :sorting
  """
  def settlement_file_options(), do: ["unik", "unik_with_sums", "eg"]

  @doc """
  Available values for :sorting
  """
  def sorting_options(), do: ["default", "moved_out_last", "wise_home_only"]

  @doc """
  Available values for :tenancy_pdf_type
  """
  def tenancy_pdf_type_options(), do: ["concatenated", "merged", "all"]
end
