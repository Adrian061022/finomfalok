<?php

namespace App\Http\Controllers;

use App\Models\Dish;
use App\Http\Controllers\Controller;
use Illuminate\Http\Request;

class DishController extends Controller
{
    /**
     * Display a listing of the resource.
     */
    public function index()
    {
        return response()->json(Dish::all(), 200);
    }

    /**
     * Show the form for creating a new resource.
     */
    public function search($query)
    {
        $dish = Dish::where('name', 'like', "%$query%")
            ->orWhere('category', 'like', "%$query%")
            ->get();

        return response()->json($dish, 200);
    }

    /**
     * Store a newly created resource in storage.
     */
    public function store(Request $request)
    {
        $validated = $request->validate([
            'name'=>'required|string|max:255',
            'description'=>'nullable|string',
            'category'=>'required|string|max:50',
            'price'=>'required|numeric',
        ]);

        $dish = Dish::create($validated);
        return response()->json($dish, 201);
    }

    /**
     * Display the specified resource.
     */
    public function show(Dish $dish)
    {

    }

    /**
     * Show the form for editing the specified resource.
     */
    public function edit(Dish $dish)
    {
        //
    }

    /**
     * Update the specified resource in storage.
     */
    public function update(Request $request, $id)
    {
        $dish = Dish::findOrFail($id);

        $validated = $request->validate([
            'name'=>'required|string|max:255',
            'description'=>'nullable|string',
            'category'=>'required|string|max:50',
            'price'=>'required|numeric',
        ]);

        $dish->update($validated);

        return response()->json($dish, 200);
    }

    /**
     * Remove the specified resource from storage.
     */
    public function destroy($id)
    {
        $dish = Dish::findOrFail($id);
        $dish->delete();
        return response()->json(['message' => 'Sikeres törlés'], 200);
    }
}
