// @templateId ThresholdSwitch
// @templateName Threshold switch with ports
// @templateName.de Schwellwertschalter mit Ports
// @category Examples
// @category.de Beispiele
// @author Test Author
// @version 1.0.0
// Switches "above" on when "value" rises above threshold + hysteresis and off when it falls below threshold - hysteresis.
// Placed on a logic page, the node has 2 inputs, 2 parameters and 3 outputs of different types.
// @inputs 2
// @input1 value: number = 0
// @input2 enable: bool = true
// @params 2
// @param1 threshold: number = 20
// @param2 hysteresis: number = 1
// @outputs 3
// @output1 above: bool
// @output2 difference: number
// @output3 state: string
if (node.trigger !== 'input') return;
const s = node.state;
s.above ??= false;
if (!enable) {
  s.above = false;
  return { above: false, difference: value - threshold, state: 'disabled' };
}
if (!s.above && value > threshold + hysteresis) s.above = true;
else if (s.above && value < threshold - hysteresis) s.above = false;
return { above: s.above, difference: value - threshold, state: s.above ? 'above' : 'below' };
