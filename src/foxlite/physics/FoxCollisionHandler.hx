package foxlite.physics;

#if foxlite_physics
@:cppFileCode('
// To-do: rewrite this?

#pragma once
#ifndef HXCPP_H
#include <hxcpp.h>
#endif
#include "linc_box3d.h"
#include <vector>

namespace linc {
    namespace box3d {
        inline std::vector<b3MeshData*>& getOverworldMeshes() {
            static std::vector<b3MeshData*> meshes;
            return meshes;
        }

        inline void storeOverworldMesh(b3MeshData* mesh) {
            if (mesh != nullptr)
                getOverworldMeshes().push_back(mesh);
        }

        inline void destroyOverworldMeshes() {
            auto& meshes = getOverworldMeshes();
            for (b3MeshData* mesh : meshes)
                b3DestroyMesh(mesh);
            meshes.clear();
        }
    }
}')
extern class FoxCollisionHandler {
    /**   
     * Stores a collision mesh for destruction later
    */
	@:native("linc::box3d::storeMesh")
    public static function storeMesh(mesh:cpp.RawPointer<B3MeshDataNative>):Void;

    /**
     * Destroys all stored collision meshes
    */
	@:native("linc::box3d::destroyMeshes")
	public static function destroyMeshes():Void;
}
#end