defmodule GasolineSimulator.Data.Regions do
  alias GasolineSimulator.Data.Catalog

  @ids [:north, :northeast, :southeast, :south]
  @sales_filename "anp_2025_regional_gasoline_c_sales.json"
  @sales_path Path.expand("../../../data/curated/#{@sales_filename}", __DIR__)
  @external_resource @sales_path
  @sales_source File.read!(@sales_path)

  %{"year" => 2025, "national_sales_liters" => total, "sales_liters" => sales} =
    Jason.decode!(@sales_source)

  volumes = Map.values(sales)

  unless MapSet.new(Map.keys(sales)) == MapSet.new(@ids, &Atom.to_string/1) and
           is_integer(total) and total > 0 and
           Enum.all?(volumes, &(is_integer(&1) and &1 > 0)) and
           Enum.sum(volumes) == total do
    raise ArgumentError, "Invalid 2025 ANP regional sales totals"
  end

  @demand_shares Map.new(@ids, fn region ->
                   {region, Map.fetch!(sales, Atom.to_string(region)) / total}
                 end)

  @uf %{
    "AC" => :north,
    "AP" => :north,
    "AM" => :north,
    "PA" => :north,
    "RO" => :north,
    "RR" => :north,
    "TO" => :north,
    "AL" => :northeast,
    "BA" => :northeast,
    "CE" => :northeast,
    "MA" => :northeast,
    "PB" => :northeast,
    "PE" => :northeast,
    "PI" => :northeast,
    "RN" => :northeast,
    "SE" => :northeast,
    "DF" => :southeast,
    "GO" => :southeast,
    "MT" => :southeast,
    "MS" => :southeast,
    "ES" => :southeast,
    "MG" => :southeast,
    "RJ" => :southeast,
    "SP" => :southeast,
    "PR" => :south,
    "RS" => :south,
    "SC" => :south
  }

  def ids, do: Map.keys(@demand_shares)

  def of_plant(id), do: Map.fetch!(@uf, Catalog.find(id).uf)

  def demand(national_m3, region) when is_number(national_m3) do
    national_m3 * Map.fetch!(@demand_shares, region)
  end

  def write_study_input!(output_dir) do
    File.write!(Path.join(output_dir, @sales_filename), @sales_source, [:exclusive])
  end
end
