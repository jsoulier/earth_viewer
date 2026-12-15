struct Output
{
    float4 Position : SV_Position;
    float2 Texcoord : TEXCOORD0;
};

Output main(uint VertexID : SV_VertexID)
{
    Output output;
    output.Texcoord = float2((VertexID << 1) & 2, VertexID & 2);
    output.Position = float4(output.Texcoord * 2.0f - 1.0f, 0.0f, 1.0f);
    output.Position.y *= -1.0;
    return output;
}
