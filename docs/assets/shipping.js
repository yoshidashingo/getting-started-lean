// 導入用の計算例。すべての入力についての証明は Shipping.lean で検査する。
const demo = document.querySelector(".shipment");
if (demo) {
  const ordered = demo.querySelector("#ordered");
  const stock = demo.querySelector("#stock");
  const boxes = demo.querySelector(".boxes");
  const result = demo.querySelector("output");

  function updateShipment() {
    const count = Math.min(ordered.valueAsNumber, stock.valueAsNumber);
    for (const input of [ordered, stock]) {
      const value = input.value + "個";
      input.nextElementSibling.textContent = value;
      input.setAttribute("aria-valuetext", value);
    }
    boxes.replaceChildren();
    for (let i = 0; i < count; i++) {
      boxes.append(document.createElement("span"));
    }
    result.textContent = "出荷数　" + count + "個";
  }

  demo.addEventListener("input", updateShipment);
  updateShipment();
  demo.hidden = false;
}
