module tb;
  reg [3:0] a, b;
  reg cin;
  wire [3:0] sum;
  wire cout;
  
  adder_4bit uut(a, b, cin, sum, cout);
  
  initial begin
    $monitor("a=%b b=%b cin=%b | sum=%b cout=%b", a,b,cin,sum,cout);
    a=4'b0101; b=4'b0011; cin=0; #10;
    a=4'b1111; b=4'b0001; cin=0; #10;
    a=4'b1010; b=4'b0101; cin=1; #10;
    $finish;
  end
endmodule
