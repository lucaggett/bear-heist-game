@tool
extends MeshInstance3D

@export var grid_size := 100
@export var cell_size := 0.5

func _ready():
	generate_grid()

func generate_grid():
	var mesh := ImmediateMesh.new()
	mesh.surface_begin(Mesh.PRIMITIVE_LINES)

	var size := grid_size * cell_size

	for i in range(grid_size + 1):
		var x = i * cell_size
		
		mesh.surface_add_vertex(Vector3(x,0,0))
		mesh.surface_add_vertex(Vector3(x,0,size))

		mesh.surface_add_vertex(Vector3(0,0,x))
		mesh.surface_add_vertex(Vector3(size,0,x))
		

	mesh.surface_end()

	self.mesh = mesh
	
	self.position += Vector3(1,0,1) * cell_size
