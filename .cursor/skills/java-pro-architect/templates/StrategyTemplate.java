/** Guru Strategy Pattern Template */
public interface BusinessStrategy {
    boolean supports(String type);
    void execute(Context ctx);
}
