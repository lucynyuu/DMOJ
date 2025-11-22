@scanFormat = constant [5 x i8] c"%d%d\00"
@printFormat = constant [4 x i8] c"%d\0A\00"

declare noundef i32 @scanf(ptr nocapture noundef readonly, ...)

declare noundef i32 @printf(ptr nocapture noundef readonly, ...)

define i32 @main() {
  %N = alloca i32, align 4
  %1 = call i32 (ptr, ...) @scanf(ptr nonnull @printFormat, ptr nonnull %N)
  %n.pr = load i32, ptr %N, align 4
  %con1 = icmp sgt i32 %n.pr, 0
  br i1 %con1, label %mid, label %end

mid:
  %n2 = phi i32 [ %val, %mid ], [ %n.pr, %0 ]
  %a = alloca i32, align 4
  %b = alloca i32, align 4
  %2 = call i32 (ptr, ...) @scanf(ptr nonnull @scanFormat, ptr nonnull %a, ptr nonnull %b)
  %al = load i32, ptr %a, align 4
  %bl = load i32, ptr %b, align 4
  %c = add i32 %bl, %al
  %3 = call i32 (ptr, ...) @printf(ptr nonnull dereferenceable(1) @printFormat, i32 %c)
  %val = add nsw i32 %n2, -1
  store i32 %val, ptr %N, align 4
  %con = icmp ugt i32 %n2, 1
  br i1 %con, label %mid, label %end

end:
  ret i32 0
}
