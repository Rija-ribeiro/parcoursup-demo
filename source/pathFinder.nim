import std/tables
from std/algorithm import reverse
type
  Node = Table[int, float]
  Link = object
    parentId: int
    dist: float
  Path* = seq[int]
  World* = seq[Node]

func newNode*(world: var World): int =
  world.add(default(Node))
  return len(world) - 1

func getLength(world: World, idA, idB: int): float = world[idA][idB]

func addOneWay*(world: var World, idA, idB: int, length: float) =
  world[idA][idB] = length

func addTwoWay*(world: var World, idA, idB: int, length: float) =
  addOneWay(world, idA, idB, length)
  addOneWay(world, idB, idA, length)

func searchPath*(world: World, idA, idB: int): Path =
  var tree: Table[int, Link]
  tree[idA] = Link(parentId: idA, dist:0)
  var pendingNode:seq[int] = @[idA]
  while len(pendingNode) != 0:
    let curentId = pendingNode[0]
    for neighborId in world[curentId].keys:
      let totalDistance = tree[curentId].dist + world[curentId][neighborId]
      if neighborId in tree:
        if  totalDistance >= tree[neighborId].dist:
          continue
      tree[neighborId] = Link(parentId:curentId, dist:totalDistance)
      if neighborId notin pendingNode:
        pendingNode.add(neighborId)
    pendingNode.delete(0)
  if idB in tree:
    var curentId = idB
    while curentId != idA:
      result.add(curentId)
      curentId = tree[curentId].parentId
    result.reverse()
  else: return @[]

