from typing import TypeVar, Protocol, Any, Tuple, List
from abc import abstractmethod
import random

from .BST import BST


# Declare generic type variables K denoting the type of keys (comparable) and V denoting the type of values.
class Comparable (Protocol):
    @abstractmethod
    def __eq__(self, other: Any) -> bool: ... # equal
    @abstractmethod
    def __ne__(self, other: Any) -> bool: ... # not equal
    @abstractmethod
    def __lt__(self, other: Any) -> bool: ... # less than
    @abstractmethod
    def __le__(self, other: Any) -> bool: ... # less than or equal
    @abstractmethod
    def __gt__(self, other: Any) -> bool: ... # greater than
    @abstractmethod
    def __ge__(self, other: Any) -> bool: ... # greater than or equal

K = TypeVar('K', bound = Comparable)
V = TypeVar('V')

# TODO:  the keys in the tree should be ordered --- for every node in the tree
# (1) the key of all nodes in its left subtree is less than the node’s own key 
# (2) the key of all nodes in its right subtree is greater than the node’s own key
def is_valid(bst: BST[K,V]) -> bool:
    # A valid BST has strictly increasing keys in an in-order traversal.
    stack = []
    node = bst
    previous_key = None
    has_previous = False
    while stack or not node.is_leaf():
        while not node.is_leaf():
            stack.append(node)
            node = node.get_left()
        node = stack.pop()
        key = node.key()
        if has_previous and not previous_key < key:
            return False
        previous_key = key
        has_previous = True
        node = node.get_right()
    return True

# TODO: checks the two BSTs are equivalent in terms of the containing (key, value) pairs while disregarding the differences between tree structures.
# NOTE you can use the BST::to_list() to get all (key, value) pairs in a BST tree.
def equivalent(bst1: BST[K,V], bst2: BST[K,V]) -> bool:
    # Compare entries in key order; values need not be hashable or ordered.
    return sorted(bst1.to_list(), key=lambda entry: entry[0]) == sorted(
        bst2.to_list(), key=lambda entry: entry[0]
    )

def insertions(bst: BST[K,V]) -> List[Tuple[K,V]]:
    return bst.to_list()
