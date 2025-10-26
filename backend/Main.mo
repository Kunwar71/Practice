import List "mo:base/List";

actor {

     var notes: List.List<Text> = List.nil<Text>();

    notes := List.push("A", notes);
    notes := List.push("B", notes);
    notes := List.push("C", notes);
    notes := List.push("D", notes);

     public query func getNotes(): async List.List<Text> {
         return notes;
     };

     public func take(index: Nat) {
         notes := List.take(notes, index);
     };

    public func drop(index: Nat) {
         notes := List.drop(notes, index);
     };

}