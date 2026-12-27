defmodule WotexHome.Rules.RuntimeGateBoundaryTest do
  @moduledoc false

  use ExUnit.Case, async: true

  alias WotexHome.Rules.{OverrideLease, RuntimeGate}

  test "leases stay local to their target, epoch and half-open lifetime" do
    lease =
      struct!(OverrideLease,
        target_id: "lamp",
        operator_id: "operator",
        authority_epoch: 1,
        start_ms: 10,
        expires_ms: 20,
        basis_revision: 1
      )

    for now <- [9, 10, 11, 19, 20, 21],
        epoch <- [1, 2],
        permission <- [:deny, :unknown, :allow],
        targets <- [["lamp", "fan"], ["fan", "lamp"]] do
      expected =
        case permission do
          :allow when epoch == 1 and now in 10..19 -> :operator_override
          :allow -> :allow
          :deny -> :safety_denied
          :unknown -> :safety_unknown
        end

      assert {:ok, %{"lamp" => ^expected, "fan" => :allow}} =
               RuntimeGate.decisions(
                 targets,
                 %{"lamp" => permission, "fan" => :allow},
                 [lease],
                 epoch,
                 now
               )
    end
  end
end
