shader_type spatial;
uniform float time;
render_mode blend_mix; // Para que sea transparente

void fragment() {
    // 1. El Color
    ALBEDO = vec3(0.1, 0.3, 0.5); // Un color azul oscuro
    
    // 2. La Transparencia
    ALPHA = 0.7; // 1.0 es opaco, 0.0 es invisible
    
    // 3. El Brillo
    ROUGHNESS = 0.05; // 0.0 es un espejo, 1.0 es mate
    METALLIC = 0.2;
}

void vertex() {
    // 4. Las Olas (Moviendo los vértices)
    // Combina dos ondas senoidales que se mueven en el tiempo
    float wave1 = sin(time * 2.0 + VERTEX.x * 1.0) * 0.1;
    float wave2 = cos(time * 1.0 + VERTEX.z * 1.0) * 0.1;
    
    // Aplica la ola al eje Y (altura)
    VERTEX.y += (wave1 + wave2);
}